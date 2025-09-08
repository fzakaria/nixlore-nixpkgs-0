From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.6.25 -> 0.6.26
Date: Mon, 08 Sep 2025 12:37:01 +0000
Message-ID: <441093.c3266098015@nixpkgs.nixlore.dev>
In-Reply-To: <441093@nixpkgs.nixlore.dev>
References: <441093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441093#issuecomment-3266098015
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pyproject.toml` in [Diff](https://github.com/open-webui/open-webui/compare/v0.6.25...v0.6.26) moves some `dependencies` to `optional-dependencies`, shouldn’t we include that in this PR?
>
> https://private-user-images.githubusercontent.com/23645788/486679926-05553a0a-0f0c-4694-abd8-9bed886b7807.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NTczMzUyOTEsIm5iZiI6MTc1NzMzNDk5MSwicGF0aCI6Ii8yMzY0NTc4OC80ODY2Nzk5MjYtMDU1NTNhMGEtMGYwYy00Njk0LWFiZDgtOWJlZDg4NmI3ODA3LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTA5MDglMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwOTA4VDEyMzYzMVomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTZhZWQ0NDg2ZWFhOGU3NjI5MzQwMGYyZTUzM2IwY2Q1YmYxY2IyMzhhZGYwMDkwYjgxNTQ0NmUwOTg3Y2U3NGMmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.O2mZ8jbKCb6aD_q2C0a0Piu6Wkb1updyI8kx1-FX1JU

I didn't do that because I thought it could be a breaking change for users using pgvector. But I'm fine with either way, I don't have a strong opinion on this.
