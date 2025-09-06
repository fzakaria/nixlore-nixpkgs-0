From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse, clickhouse-lts: fix darwin build
Date: Sat, 06 Sep 2025 06:59:48 +0000
Message-ID: <440536.c3261432068@nixpkgs.nixlore.dev>
In-Reply-To: <440536@nixpkgs.nixlore.dev>
References: <440536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440536#issuecomment-3261432068
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd also remove the lts thing from pname to not force a rebuild. The lts string is already a part of the version string
```
pname = "clickhouse" + lib.optionalString lts "-lts";
```
Probably out of scope for this pr though.
