From: "sadorowo" <sadorowo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] invidious: pass configuration in INVIDIOUS_CONFIG as YAML
Date: Tue, 02 Dec 2025 16:54:37 +0000
Message-ID: <448855.c3603037086@nixpkgs.nixlore.dev>
In-Reply-To: <448855@nixpkgs.nixlore.dev>
References: <448855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448855#issuecomment-3603037086
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > https://private-user-images.githubusercontent.com/97941280/503706149-14a2a206-ad8f-436b-b2b8-959360e84946.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NjQ2MDYxMTQsIm5iZiI6MTc2NDYwNTgxNCwicGF0aCI6Ii85Nzk0MTI4MC81MDM3MDYxNDktMTRhMmEyMDYtYWQ4Zi00MzZiLWIyYjgtOTU5MzYwZTg0OTQ2LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTEyMDElMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUxMjAxVDE2MTY1NFomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWY5Y2ZkMmE5NjYzNzFkYWYwYmEyMjEwMWZiZWQxY2YyZDkyZDBlZDFkNGY5ZjA5NjRlMTU3MjU1NjkzYWMyOTUmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.nP1QXab14zuaC5mHvOOamHIGfU3Q84yyMhA5bB7n54E It seems that this error is unrelated to this issue. It's related to Invidious sighelper. For some reason it isn't listening on port 2999
> > (By the way, NixOS module for invidious companion still isn't implemented. I guess we're waiting for native Deno build tool?)
>
> I disabled `inv-sig-helper` and switched to `companion` (in a docker container), but invidious still crashes the same way. Were you able to fix your instance @sadorowo?

for me it's working, I only have some issues on trending page due to missing token from YT. I will try to update companion and see what happens
