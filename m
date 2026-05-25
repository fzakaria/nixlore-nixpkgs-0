From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: 53.11 -> 53.14
Date: Mon, 25 May 2026 12:45:19 +0000
Message-ID: <521846.c4534355466@nixpkgs.nixlore.dev>
In-Reply-To: <521846@nixpkgs.nixlore.dev>
References: <521846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521846#issuecomment-4534355466
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I consistently get 
```
error: hash mismatch in fixed-output derivation '/nix/store/kzb21l3vza90qhb7zn8zf5yf2ryag0b5-source.drv':
         specified: sha256-UOmp84VoY/pam99T2ktAYH3N3cFMSIb9v8KOTZCof8U=
            got:    sha256-8OvJ8NULgfR+S0kzOSmQvplhPT7wcxw02sRkG450ptE=
```
when building `dfhack`?
