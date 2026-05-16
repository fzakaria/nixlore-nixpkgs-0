From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_SOGo_before_5.12.7,_when_PostgreSQL_or_MariaDB_is_used,_and?= =?utf-8?q?_=E2=80=A6?=
Date: Sat, 16 May 2026 10:23:09 +0000
Message-ID: <520460.c4466572646@nixpkgs.nixlore.dev>
In-Reply-To: <520460@nixpkgs.nixlore.dev>
References: <520460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520460#issuecomment-4466572646
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

25.11 is using 5.12.4 so backporting the change using the label is not going to work. A human needs to handle the cherry-picks of the commits and open a PR.

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests
