From: "iam-TJ" <iam-TJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "linux: add MODULE_DECOMPRESS to common-config.nix"
Date: Wed, 05 Aug 2026 06:28:06 +0000
Message-ID: <549398.c5188355258@nixpkgs.nixlore.dev>
In-Reply-To: <549398@nixpkgs.nixlore.dev>
References: <549398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549398#issuecomment-5188355258
X-GitHub-Login: iam-TJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That grep doesn't account for the packages that are performing module compression on their own in their Makefiles (for example), right?

I couldn't find any examples of that using:
```
$ git grep -n '[\t ]xz ' | grep Makefile
```
