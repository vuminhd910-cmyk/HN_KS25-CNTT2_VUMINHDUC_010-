create database  cinema ; 
use cinema ; 
create table Movies  ( 
movie_id varchar(5) not null primary key , 
title varchar(100) not null unique , 
duration int not null, -- thời lượng (phút) 
category varchar(50) not null -- (thể loại phim) 
); 

create table Showtimes(
show_id varchar(5) primary key not null , 
movie_id varchar(5) not null , 
 room_name varchar(50) not null , -- tên phòng chiếu 
 start_time datetime not null , -- giờ bắt đầu chiếu 
 ticket_price decimal(10,2) not null  , -- giá vé suất chiếu 
 foreign key (movie_id) references Movies(movie_id)
); 

create table Customers( 
customer_id varchar(5) primary key not null, 
full_name varchar(100) not null, 
email varchar(100) not null unique, 
phone varchar(15) not null unique 
); 

create table Tickets(
ticket_id int primary key not null auto_increment, 
show_id varchar(5) not null , 
customer_id varchar(5) not null , 
seat_number varchar(10) not null, -- số ghế(VD: A01, B02) 
status varchar(20) not null,  -- 'Booked' 'Cancelled' 
foreign key (show_Id) references Showtimes(show_id) , 
foreign key (customer_id) references Customers(customer_id) 
); 

insert into Movies(movie_id, title, duration, category) 
values 
('M01', 'Avartar 2', 190, 'Hành động'), 
('M02', 'Joker', 120, 'Tâm lý'), 
('M03', 'Toy Story 4', 100, 'Hoạt hình'), 
('M04', 'Interstellar', 169, 'Khoa học'); 

insert into Showtimes(show_id, movie_id, room_name, start_time, ticket_price) 
values 
('S01','M01', 'Cinema 01', '2025-10-01 19:00:00', 120000.00), 
('S02', 'M02', 'Cinema 02', '2025-10-01 20;00;00', 90000.00), 
('S03', 'M03', 'Cinema 01', '2025-10-02 09:00:00', 80000.00), 
('S04', 'M04', 'Cinema 03', '2025-10-02 14:00:00', 150000.00); 


insert into Customers(customer_id, full_name, email, phone) 
values 
('C01', 'Nguyễn Văn An', 'an.nv@gmail.com', '0911111111'), 
('C02', 'Nguyễn Thị Mai', 'mai.nt@gmail.com','0922222222'), 
('C03', 'Trần Quang Hải', 'hai.tq@gmail.com', '0933333333'); 

insert into Tickets(show_id, customer_id, seat_number, status)
values
('S01', 'C01', 'A01', 'Booked'), 
('S02', 'C02', 'B05', 'Booked'), 
('S01', 'C03', 'A02', 'Cancelled'), 
('S04', 'C01', 'C10', 'Booked'), 
('S03', 'C02', 'D01', 'Booked'); 
-- câu 3 : 
update Showtimes  
set ticket_price = ticket_price * 1.1 
where show_id = 'S01'; 

-- câu 4 : 
update Customers 
set phone = '0988888888' 
where full_name = 'Nguyễn Văn An' ; 

-- câu 5 : 
delete from Tickets 
where status = 'Cancelled' ;  

-- câu 6 : 
select * from Movies 
where duration > 120 ; 

-- câu 7 : 
select full_name, email 
from Customers 
where full_name like '%Mai%' ;  

-- câu 8 : 
select show_id, room_name, start_time 
from Showtimes 
order by start_time desc; 

-- câu 9 : 
 select * from Showtimes 
 order by ticket_price desc 
 limit 3 ; 
 
 -- câu 10 : 
 select title, duration
 from Movies 
 limit 2 offset 1 ; 
 
 
 -- câu 12 : 
 select * , start_time 
 from Movies 
 left join Showtimes on Showtimes.movie_id = Movies.movie_id ; 
 
 -- câu 13 : 
select status , count(ticket_id) total_Tickets 
from Tickets 
group by status ;  

-- câu 15 : 
select show_id, room_name, ticket_price 
from Showtimes 
where ticket_price < ALL(select avg(ticket_price) from Showtimes) ; 








