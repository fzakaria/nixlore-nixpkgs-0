From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 35.0.3 -> 35.0.4
Date: Wed, 09 Dec 2026 12:05:10 +0000
Message-ID: <595339.c7550399968@nixpkgs.nixlore.dev>
In-Reply-To: <595339@nixpkgs.nixlore.dev>
References: <595339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595339#issuecomment-7550399968
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is now a [v35.0.5](https://github.com/nextcloud/desktop/releases/tag/v35.0.5) and the v35.0.4 Tag was deleted:
> https://private-user-images.githubusercontent.com/15121114/730683906-3e7417c0-44ef-491b-bf07-4fe3330a9c4f.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3OTY4MTc5NjUsIm5iZiI6MTc5NjgxNzY2NSwicGF0aCI6Ii8xNTEyMTExNC83MzA2ODM5MDYtM2U3NDE3YzAtNDRlZi00OTFiLWJmMDctNGZlMzMzMGE5YzRmLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNjEyMDklMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjYxMjA5VDEyMDEwNVomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWY5NWEzZmJjZTg5OGMyZDY1ZDQyZGI5MWM3YzhkMzFmZjRlYTJkYTJjZGUzYTBjMDNiYTczOTYyMjBlMGZjNGQmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JnJlc3BvbnNlLWNvbnRlbnQtdHlwZT1pbWFnZSUyRnBuZyJ9.auZh-n7xqumc9h4M4lmFG58pATFuF29rViuUj74VgT4

won't this become a problem in newer builds? Like, if the tag has been removed, nix can't clone it anymore, right? Or does nix link to the commit itself?
Also the tag has been named 'v35.0.4_DO_NOT_USE' by nextcloud
