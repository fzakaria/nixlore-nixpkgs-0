From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixodbcDrivers.duckdb: 1.5.5.0 -> 1.5.6.0
Date: Tue, 29 Sep 2026 06:22:33 +0000
Message-ID: <568111.r5348490159@nixpkgs.nixlore.dev>
In-Reply-To: <568111@nixpkgs.nixlore.dev>
References: <568111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568111#pullrequestreview-5348490159
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM! 

Also seems like this version update has a change for MacOS compatibility? 
- https://github.com/duckdb/duckdb-odbc/releases/tag/v1.5.6.0
- https://github.com/duckdb/duckdb-odbc/pull/519

I will have to test this further tomorrow but we may also be able to enable this for Darwin!

Reviewed-by: 81reap <81reap@users.noreply.github.com>
