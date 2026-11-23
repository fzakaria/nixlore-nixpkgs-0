From: "dbeecham" <dbeecham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_textsearch: 1.5.1 -> 1.6.0
Date: Mon, 23 Nov 2026 18:26:11 +0000
Message-ID: <592204.c7110161070@nixpkgs.nixlore.dev>
In-Reply-To: <592204@nixpkgs.nixlore.dev>
References: <592204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592204#issuecomment-7110161070
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have verified that databases will continue to work as normal even if `ALTER EXTENSION` hasn't been executed. I tested both previous databases with the old pg_textsearch extension installed as well as setting up a new database.
