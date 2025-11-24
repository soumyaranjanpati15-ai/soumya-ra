#Assignment 1 

#What is the total number of orders placed? #15000
select count(orderid) from ele_store1 

# What are the unique channels present and how many are there?
select channel,count(*) from ele_store1 group by channel;

#How many cities are there? #263
select count(distinct city) as num_cities from ele_store1;

#Query the total cities count by Country
select country,count(city) from ele_store1 group by country;

#How many products are there? #1638
select count(distinct productname) as num_products from ele_store1;

#Query the total sales and total profit? #Total sales 5,53,91,759 , Total Profit 3,15,87,437
select sum(sales) as total_sales,sum(profit) as total_profit from ele_store1;

#Query the total sales by region and country?
select region,country,sum(sales) as total_sales from ele_store1 group by region,country;

#Query the total order qty by promotion name? 
select promotionname , sum(orderqty) as total_order_qty from ele_store1 group by promotionname;

#How much the total sales happened in Asia region? #1,24,12,345 
select sum(sales) as total_sales_asia from ele_store1 where Region = "Asia";

#How much profit got in Asia region and India? 
#profit in Asia #7,14,46,93 
select sum(profit) as profit_asia from ele_store1 where region = "Asia";
#profit in India #3,57,657
select sum(profit) as profit_india from ele_store1 where country = "India";

#Query the total order qty by Manufacturer and Product Name? 
SELECT Manufacturer, ProductName,
       SUM(OrderQty) AS total_order_qty
FROM ele_store1
GROUP BY Manufacturer, ProductName
ORDER BY total_order_qty DESC;

#Query the total order quantity greater than 27 by city?
SELECT City,
       SUM(OrderQty) AS total_order_qty
FROM ele_store1
GROUP BY City
HAVING SUM(OrderQty) > 27;

#  How much total sales happened in China and Beijing? #6,59,69,53 
SELECT SUM(Sales) AS total_sales_china_beijing
FROM ele_store1
WHERE Country = 'China'
  AND City = 'Beijing';
  
 # How much total sales happened in Asian Holiday Promotion? #3,61,51,93
 SELECT SUM(Sales) AS total_sales_asian_holiday
FROM ele_store1
WHERE PromotionName LIKE '%Asian Holiday%';

#How much total profit value by Contoso, Ltd Manufacturer?56,70,159
SELECT SUM(Profit) AS total_profit_contoso
FROM ele_store1
WHERE Manufacturer = 'Contoso, Ltd';

#Query the total sales and total order qty by productcategory? 
SELECT ProductCategory,
       SUM(Sales) AS total_sales,
       SUM(OrderQty) AS total_order_qty
FROM ele_store1
GROUP BY ProductCategory;

#Query the total sales value in between 1057 and 26700 by Region?
SELECT Region,
       SUM(Sales) AS total_sales
FROM ele_store1
WHERE Sales BETWEEN 1057 AND 26700
GROUP BY Region;

#How many orders placed in Pittsfield city? #31
SELECT COUNT(*) AS orders_pittsfield
FROM ele_store1
WHERE City = 'Pittsfield';

# Query the total sales and total profit by region, country and city?
SELECT Region,
       Country,
       City,
       SUM(Sales) AS total_sales,
       SUM(Profit) AS total_profit
FROM ele_store1
GROUP BY Region, Country, City
ORDER BY Region, Country, City;

#Query the total unit cost and total price by productcategory, productsubcategory 
and Manufacturer?
SELECT ProductCategory,
       ProductSubcategory,
       Manufacturer,
       SUM(UnitCost) AS total_unit_cost,
       SUM(Price) AS total_price
FROM ele_store1
GROUP BY ProductCategory, ProductSubcategory, Manufacturer;
