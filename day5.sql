use library_database_management_system;
-- using inner join

select *
 from book inner join author
 on book.author_id =  author.author_id;

 -- using left  join
 
 
select *
 from book left join author
 on book.author_id = author.author_id ;

 -- using right  join
select *
 from book right join author
 on book.author_id = author.author_id ;
 
-- using full join

-- select *
--  from book full join author
--  on book.author_id = author.author_id ;
--  full join is not supported in mysql so we use union keyword

 
select * from book 
left join author on book.author_id = author.author_id
union
select * from book 
right join author on book.author_id = author.author_id;

-- inner join 
-- 1)show all loans with the book title and the member who borrowed it
select loan.loan_id, book.title, member.name, loan.loan_date
from loan
inner join book on loan.book_id = book.book_id
inner join member on loan.member_id = member.member_id;


--2) List all authors and their books:

select author.name as author_name, book.title as book_title
from author
inner join book on author.author_id = book.author_id;

-- left join
-- 1)List all members and the books they borrowed (show NULL if they never borrowed):

select *
from member
left join loan on member.member_id = loan.member_id
left join book on loan.book_id = book.book_id;

-- 2)Show all authors and their books (even if the author has no books):

select author.name as author_name, book.title as book_title
from author
left join book on author.author_id = book.author_id;

-- right join
-- 1)Show all books with their authors (even if no author is assigned):

select book.title, author.name
from book
right join author on book.author_id = author.author_id;

-- 2)Show all loans with member names (even if some members never borrowed → they won’t appear since loan is on left):
select loan.loan_id, member.name
from loan
right join member on loan.member_id = member.member_id;


-- full outer join

-- --1) List all authors and books, even if some have no relation:


select author.name, book.title
from author
left join book on author.author_id = book.author_id

union

select author.name, book.title
from author
right join book on author.author_id = book.author_id;



