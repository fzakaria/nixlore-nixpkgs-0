From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uncompyle6: 3.9.2 -> 3.9.3
Date: Mon, 29 Sep 2025 17:28:29 +0000
Message-ID: <447237.c3348169456@nixpkgs.nixlore.dev>
In-Reply-To: <447237@nixpkgs.nixlore.dev>
References: <447237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447237#issuecomment-3348169456
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking the same thing, but:
```Makefile
check-3.9 check-3.10 check-3.11 check-3.12 check-3.13: check-bytecode
	@echo "Note that we do not support decompiling this version's bytecode - no 3.9 tests run"
```
in https://github.com/rocky/python-uncompyle6/blob/3.9.3/test/Makefile
