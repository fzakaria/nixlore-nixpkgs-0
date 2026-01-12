From: "karol-broda" <karol-broda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Mon, 12 Jan 2026 20:45:25 +0000
Message-ID: <479368.c3740418895@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3740418895
X-GitHub-Login: karol-broda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unless there is a way to prevent the auto-updating behaviour for this launcher this package is flawed. It appears like the hytale launcher will try to replace its own binary when there is a launcher update, which is not possible when it is in the nix store. Either this has to be fixed or there needs to be a way to disable auto updating (haven't seen any info regarding this yet). If this is not fixed the package will likely break a lot.
>
> Also, its probably worth waiting for the game to come out in the first place to see if it doesnt need any extra dependencies like java for instance.
> https://private-user-images.githubusercontent.com/36563463/534767828-3626e056-7192-4cb1-8e2e-899fa984e748.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NjgyNTA4MzYsIm5iZiI6MTc2ODI1MDUzNiwicGF0aCI6Ii8zNjU2MzQ2My81MzQ3Njc4MjgtMzYyNmUwNTYtNzE5Mi00Y2IxLThlMmUtODk5ZmE5ODRlNzQ4LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNjAxMTIlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjYwMTEyVDIwNDIxNlomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTFjNGYwZWRhZDZmNzUzZmM2ZDRmYjlhMzc1NWExYTQ0MzI2YzcwY2ZmMGNlMjRjZmEyZjJjZWY4OGIxMzk5ZDYmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.sNELWbNcPi-jCiAPo9biYEGO5wFwiXjjNi0OBsfcR6U

https://github.com/user-attachments/assets/5f096429-70a4-4110-8490-e8b8525592e6
for me it is already disabled
