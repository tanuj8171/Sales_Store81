 use IndiaDB;

create table sales_store1(
transaction_id varchar(20),
customer_id varchar (15),
customer_name varchar (20),
customer_age int,
gender varchar (15),
product_id varchar (15),
product_name varchar (20),
product_category varchar(20),
quantiy int,
prce Float ,

payment_mode varchar (20),
purchase_date Date,
time_of_purchase Time,
status varchar (15)
);

set dateformat dmy
select * from sales_store1;
Bulk insert sales_store
from 'C:\sql notes digiperform\sales_store\sales_store.csv'
with (
Firstrow=2,
fieldterminator=',',
rowterminator='\n',
format='csv'
);

-----------------Data Cleaning
select * from sales_store

drop table sales_store;



Create Table Sales_Store(
transaction_id Varchar (20),
customer_id varchar (15),
customer_name varchar (30),
customer_age Int,
gender Varchar (10),
product_id Varchar (30),
product_name Varchar (20),
product_category varchar (30),
quantiy int,
prce Float,
payment_mode varchar (30),
purchase_date Date,
time_of_purchase Time,
status varchar (20)
);

select * from Sales_Store

--data insertion
set dateformat dmy

bulk insert sales_store
from 'C:\sql notes digiperform\sales_store\sales_store.csv'
with (
fieldterminator = ',',
rowterminator = '\n',
firstrow = 2

);

select *from Sales_Store

select * into Store_Sales from Sales_Store;


select *from Sales_Store
select *from Store_Sales

use IndiaDB
select * from Store_Sales

---Data cleaning

-------- to check duplicate data 

select transaction_id,count(*) from Store_Sales
group by transaction_id 
having count(transaction_id )>1

select *,
 row_number()over(partition by transaction_id order by transaction_id) as row_num from Store_Sales;

 with CTE AS(

 select *,
 row_number()over(partition by transaction_id order by transaction_id) as row_num from Store_Sales
 )
 SELECT *
FROM (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY transaction_id ORDER BY transaction_id) AS row_num
    FROM Store_Sales
) AS numbered_sales
WHERE row_num >1;
 
--where row_num >1
TXN240646
TXN342128
TXN855235
TXN981773


WITH CTE AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY transaction_id ORDER BY transaction_id) AS row_num
    FROM Store_Sales
)
SELECT *
FROM CTE
WHERE transaction_id in ('TXN240646','TXN342128','TXN855235','TXN981773')

  delete from CTE
   where row_num=2


   WITH CTE AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY transaction_id ORDER BY transaction_id) AS row_num
    FROM Store_Sales
)
--DELETE FROM CTE
WHERE row_num =2;


SELECT *
FROM CTE
WHERE transaction_id in ('TXN240646','TXN342128','TXN855235','TXN981773')


--------   correction  of header


exec sp_rename 'Store_Sales.quantiy','quantity';
exec sp_rename 'Store_Sales.prce','price';

select * from Store_Sales;

---- step 3 :-to check datatype

select COLUMN_NAME, DATA_TYPE
from INFORMATION_SCHEMA.COLUMNS
where TABLE_NAME='Store_Sales'


use IndiaDB


------- to check null count 

Declare @sql nvarchar (max) ='';
select @sql = STRING_AGG (
' select ''' +column_name +''' as columnname, 
count(*) as nullcount 
from ' + QUOTENAME(Table_SCHEMA) + 'Store_Sales
where ' +  QUOTENAME(COLUMN_NAME) + 'Is Null',

'Union All'
)
within group (order by column_name)
from INFORMATION_SCHEMA.COLUMNS
where TABLE_NAME = 'Store_Sales';





DECLARE @sql NVARCHAR(MAX) = '';

SELECT @sql =
STRING_AGG(
    'SELECT ''' + COLUMN_NAME + ''' AS ColumnName,
            COUNT(*) AS NullCount
     FROM ' + QUOTENAME(TABLE_SCHEMA) + '.' + QUOTENAME(TABLE_NAME) + '
     WHERE [' + COLUMN_NAME + '] IS NULL',
    ' UNION ALL '
) WITHIN GROUP (ORDER BY COLUMN_NAME)
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Store_Sales';

PRINT @sql;
-- EXEC(@sql);


exec sp_executesql @sql;




DECLARE @sql1 NVARCHAR(MAX) = '';

SELECT @sql1 = @sql1 +
'SELECT ''' + COLUMN_NAME + ''' AS ColumnName,
        COUNT(*) AS NullCount
 FROM ' + QUOTENAME(TABLE_SCHEMA) + '.' + QUOTENAME(TABLE_NAME) + '
 WHERE [' + COLUMN_NAME + '] IS NULL
 UNION ALL
'
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Store_Sales'
ORDER BY COLUMN_NAME;

-- remove last UNION ALL
SET @sql1 = LEFT(@sql1, LEN(@sql1) - 10);

PRINT @sql1;
-- EXEC(@sql);

select * from  Store_Sales
where transaction_id is null
or 
customer_id is null
or
customer_name is null
or 
customer_age is null
or 
gender is null
or
product_id is null
or
product_name is null
or 
product_category is null
or
quantity is null
or
price is null
or
payment_mode is null
or
purchase_date is null
or 
time_of_purchase is null
or

status is null


delete from Store_Sales
where transaction_id is null;

select * from Store_Sales
where customer_name= 'Ehsaan Ram'

update Store_Sales
set customer_id='CUST9494'
where transaction_id='TXN977900'



select * from Store_Sales
where customer_name= 'Damini Raju'

update Store_Sales
set customer_id='CUST1401'
where transaction_id='TXN985663'


select * from Store_Sales
where customer_id= 'CUST1003'
update Store_Sales
set customer_name='Mahika Saini',customer_age=35,gender='Male'
where transaction_id='TXN432798'

--  step 5 data cleaning

select distinct gender from Store_Sales;

update Store_Sales
set gender='M'
where gender='Male'

update Store_Sales
set gender ='F'
where gender = 'Female';

select distinct payment_mode
from Store_Sales

update Store_Sales
set payment_mode= 'Credit Card'
where payment_mode='CC'

----------- Data Analysis-----

  ---------- 1. What are the top 5 most selling products by quantity ?

  use IndiaDB;

  select * from  Store_Sales

  select top 5 product_name , sum(quantity) as total_quantity_sold from Store_Sales

  group by product_name 
  order by total_quantity_sold desc

  -- Business problem : we  don't know which products are most in demand
  -- Business impact : help prioritize stock and boost sales through targetd promotion.

  ---2 wich products are most frequently canceled?

  select  top 5 product_name , COUNT(*) as total_cancelled from Store_Sales
  where status= 'cancelled'
  group by product_name
  order by total_cancelled desc 

  --- Business problem : frequent cancellation affect revenue and customer trust,
  ----- Business Imacat : Indentfy  poor- performing products to improve qualty or remove from catalog

  -- 3 what time  of the day has the highest number of purchaes?
  
  
  select 
      case
	      when DATEPART(HOUR, time_of_purchase) Between 0 and 5 then 'Night' 
		  when DATEPART(HOUR, time_of_purchase) Between 6 and 11 then 'Morning' 
		  when DATEPART(HOUR, time_of_purchase) Between 12 and 17 then 'Afternoon' 
		  when DATEPART(HOUR, time_of_purchase) Between 18 and 23 then 'Evening' 
		end as time_of_day,
		COUNT(*) as total_order
		from Store_Sales
		group by
		case
		when DATEPART(HOUR, time_of_purchase) Between 0 and 5 then 'Night' 
		  when DATEPART(HOUR, time_of_purchase) Between 6 and 11 then 'Morning' 
		  when DATEPART(HOUR, time_of_purchase) Between 12 and 17 then 'Afternoon' 
		  when DATEPART(HOUR, time_of_purchase) Between 18 and 23 then 'Evening' 
		  End
		  
		  order by total_order desc


	--- 4who  are the  top 5 highest spending customers?

	select top 5 customer_name,sum(price*quantity) as total_spend
	from Store_Sales
	group by customer_name
	order by total_spend desc

-- 5 which product categories generate  the highest revenue ?

select 
  product_category ,
   format (sum(price * quantity),'C0', 'en-In') as revenue  from Store_Sales
   group by  product_category
   order by revenue desc 
  -- 6 what is the return / cancellation rate per product category ?

  select  product_category,
 format (count (case when status='cancelled' then 1 end)*100.0/count(*),'N2')+'%' as cancelled_percent from Store_Sales
  group by product_category
  order by cancelled_percent desc

  --- Return 
   select  product_category,
 format (count (case when status='returned' then 1 end)*100.0/count(*),'N2')+'%' as return_percent from Store_Sales
  group by product_category
  order by return_percent desc


  ------------7 what is the most perferred payment mode

  select payment_mode , count(payment_mode) as total_count from Store_Sales
  group by payment_mode
  order by total_count desc


  ----------- 8  how does age group affect purchesing behavior 
  select 
     case 
	    when customer_age between 18 and 25 then '18-25'
		when customer_age between 26 and 35 then '26-35'
		when customer_age between 36 AND 50 then '36-50'
		else '51+'
		end as customer_age,
		FORMAT(sum(price*quantity),'C0','en-IN') as total_purchase from Store_Sales 
		group by case
		 when customer_age between 18 and 25 then '18-25'
		when customer_age between 26 and 35 then '26-35'
		when customer_age between 36 AND 50 then '36-50'
		else '51+'
		end
		order by sum(price*quantity) desc
		 -- Business problem solved : undestand customer  demographics
		 --- Business Impact : Targeted marketing and product recomendation by ae group 


		 ---- 9 what's the monthly sales trend ?
		
		select 
		FORMAT(purchase_date,'YYYY-MM') as Month_Year,
		sum(price*quantity) as total_sales from Store_Sales
		group by FORMAT (purchase_date,'YYYY-MM')
		
----- Method 2

select
YEAR(purchase_date) as Years,
MONTH(purchase_date) as Months,
FORMAT(sum(price*quantity),'C0','en-In') as total_sales,
sum(quantity) as total_qantity from Store_Sales
group by YEAR(purchase_date),MONTH(purchase_date)
order by Months

-- Business Problem :  Sales Fluctuation go unnoticed
-- Business impact :  Plan inventory and marketing according to seasonal treand.



---------- Q 10 Are certain gender buying more specific categories

select gender,product_category,count(product_category) as total_purchase from Store_Sales
group by gender,product_category
order by total_purchase desc


--- Method 2
     select gender , product_category
	 FROM (
	 select gender,product_category from Store_Sales
	 ) as source_table
	pivot
	(
	count (gender)
	for gender in ([Male],[Female])
	) as pivot_table
	order by product_category






	SELECT 
    product_category,
    [Male],
    [Female]
FROM 
(
    SELECT 
        gender,
        product_category
    FROM Store_Sales
) AS source_table
PIVOT
(
    COUNT(gender)
    FOR gender IN ([Male], [Female])
) AS pivot_table
ORDER BY 
    product_category;













































