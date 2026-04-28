From: "ikcii" <ikcii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: 1.16.6 -> 1.20.4
Date: Tue, 28 Apr 2026 15:22:28 +0000
Message-ID: <508497.c4336677680@nixpkgs.nixlore.dev>
In-Reply-To: <508497@nixpkgs.nixlore.dev>
References: <508497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508497#issuecomment-4336677680
X-GitHub-Login: ikcii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like Winetricks stopped working.
>
> https://private-user-images.githubusercontent.com/37268985/576529435-29b37356-76d3-4dff-8494-ae9a51e9a4f3.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NzczODk4MzIsIm5iZiI6MTc3NzM4OTUzMiwicGF0aCI6Ii8zNzI2ODk4NS81NzY1Mjk0MzUtMjliMzczNTYtNzZkMy00ZGZmLTg0OTQtYWU5YTUxZTlhNGYzLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNjA0MjglMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjYwNDI4VDE1MTg1MlomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWYyM2UwZTY2NmMxZjA2NGYxNjBlYmUzZjE3YzFmYzc5ZWNjMjZiMmU3M2U2ZjE2MThiNmRkNThmOTk4ZjBhZTUmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JnJlc3BvbnNlLWNvbnRlbnQtdHlwZT1pbWFnZSUyRnBuZyJ9.8zy_QaHHbGjzlLwTB3xO9OYYvkmYdyypXkmCsIRSfR8
> Compared to 1.16.6.
>
> https://private-user-images.githubusercontent.com/37268985/576529729-a86ac4e4-a4d6-42b0-b6f2-4c4aab87cdc0.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NzczODk4MzIsIm5iZiI6MTc3NzM4OTUzMiwicGF0aCI6Ii8zNzI2ODk4NS81NzY1Mjk3MjktYTg2YWM0ZTQtYTRkNi00MmIwLWI2ZjItNGM0YWFiODdjZGMwLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNjA0MjglMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjYwNDI4VDE1MTg1MlomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTlkZjQyMjQ5ZWRjYjIxNDQxNmEwNTQ0OThiYWYwOWE3YzA3YzNiZjlhYjUyYjFkNzU2ZTE2NmUyOWFhNmZlYzQmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JnJlc3BvbnNlLWNvbnRlbnQtdHlwZT1pbWFnZSUyRnBuZyJ9.PpB-y-_Z-G58bpsaeBTSh7jgcF9UQoax3YjDCk6x4nY
> Don't think it's an issue with the nix packaging, but probably an upstream one. Maybe an issue with the switch to steamrt3.
>
> Otherwise, all functionality is there and the code looks good to me.

I've had the issue with winetricks not working in faugus-launcher for a really long while by now and have zero idea as to how to fix it, it might have to do with how nix packaging interacts with how faugus launches it with umu and whatnot. I should've reported it somewhere way earlier probably, looking up myself mentioning it on Discord it seems to have been an issue non-stop since at least early December 2025. I'll make an issue in a second because testing the new update still doesn't help, tested it with the PR tarball and it crashes int he exact same way
