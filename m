From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord-canary: fails to launch with OpenASAR
Date: Sat, 29 Nov 2025 09:24:40 +0000
Message-ID: <465226.c3591503478@nixpkgs.nixlore.dev>
In-Reply-To: <465226@nixpkgs.nixlore.dev>
References: <465226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465226#issuecomment-3591503478
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://private-user-images.githubusercontent.com/18248986/520328567-1b05b862-a89b-40f0-ab40-ddbeab48bf85.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NjQ0MDg0NTgsIm5iZiI6MTc2NDQwODE1OCwicGF0aCI6Ii8xODI0ODk4Ni81MjAzMjg1NjctMWIwNWI4NjItYTg5Yi00MGYwLWFiNDAtZGRiZWFiNDhiZjg1LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTExMjklMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUxMTI5VDA5MjIzOFomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTY5YmIyZWY2NTg3NTFiMGUyM2M4MzMwNDkwZGRjMDcxOGI0MWQ2MmQ0OTk2NzZhZTg0ODIxMTY3M2JkZDgzNjAmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.lTGrhoO04g7WrM55DeaEEw47zF34L6XA83yi0C0Wvgs
>
> do you have quickstart enabled here by any chance? Try disable it if you do. I have had issues on many client updates with this option enabled.

You are right, I did have it enabled. I ended up editing the `settings.json` file in the Discord Canary config folder and disabled Quickstart. After that, the app launches properly. Thank you for the tip, I will close the issue now.
