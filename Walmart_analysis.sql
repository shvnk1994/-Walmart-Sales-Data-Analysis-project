select * from "Walmart"

-- count rows 
select count(*) from "Walmart"

-- Duplicate rows 
select "Invoice ID" from "Walmart"
group by "Invoice ID" 
having count("Invoice ID")>1

-- Task 1: Identifying the Top Branch by Sales Growth Rate
SELECT "Branch",Sum("Total") as "Total_Sales" 
from "Walmart" 
group by "Branch" 
order by "Total_Sales" desc


-- Task 2: Finding the Most Profitable Product Line for Each Branch
SELECT "Branch","Product line",SUM("gross income") as "Total_income" 
from "Walmart" 
group by "Branch","Product line" 
order by "Total_income" Desc

-- Task 3: Analyzing Customer Segmentation Based on Spending
Select "Gender" , "Payment", Sum("Total") as "Total_Sales" 
from "Walmart" 
group by "Gender","Payment" 
order by "Total_Sales" desc


-- Task 4: Detecting Anomalies in Sales Transactions
Select * from "Walmart" where "Total"> (Select Avg("Total") + 3*STDDEV("Total") from "Walmart")
OR "Total" < (Select Avg("Total") - 3*STDDEV("Total") from "Walmart")


-- Task 5: Most Popular Payment Method by City
Select "City","Payment",count("Payment") as "Total_Count" 
From "Walmart" 
group by "City","Payment" 
order by "Total_Count" desc;


-- Task 6: Monthly Sales Distribution by Gender
Select extract(month from "Date") as "month","Gender",Sum("Total") as "Total_Sales" 
from "Walmart" 
group by "month","Gender" 
order by "month" asc;


-- Task 7: Best Product Line by Customer Type
select "Product line",Sum("Total") as "Total_Sales" 
from "Walmart" 
group by "Product line" 
order by "Total_Sales" desc;


-- Task 8: Identifying Repeat Customers
select "Customer ID",Count("Customer ID") as "TotalCount" 
from "Walmart" 
group by "Customer ID" 
having Count("Customer ID")>1;


-- Task 9: Finding Top 5 Customers by Sales Volume
select "Customer ID",Sum("Total") as "Total_Sales" 
from "Walmart" 
group by "Customer ID" 
order by "Total_Sales" desc 
limit 5;


-- Task 10: Analyzing Sales Trends by Day of the Week
SELECT TO_CHAR("Date", 'Day') AS "Day_of_Week", 
SUM("Total") AS "Total_Sales" 
FROM "Walmart" 
GROUP BY "Day_of_Week";


