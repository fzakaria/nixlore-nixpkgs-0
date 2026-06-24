From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.m68k.newlib
Date: Wed, 24 Jun 2026 12:32:40 +0000
Message-ID: <480211.c4789313856@nixpkgs.nixlore.dev>
In-Reply-To: <480211@nixpkgs.nixlore.dev>
References: <480211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480211#issuecomment-4789313856
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is also triggered for `ppc-embedded`

That looks like it needs [this commit](https://www.sourceware.org/git/?p=newlib-cygwin.git;a=commit;h=467b85c58f815b0695c32ff9cb7b8da07d1dfb24) ([patch](https://www.sourceware.org/git/?p=newlib-cygwin.git;a=patch;h=467b85c58f815b0695c32ff9cb7b8da07d1dfb24)).

**Edit**: Actually, it looks like there _is_ a new snapshot now. I'll have to test it, but that _should_ make all these individual patches unnecessary.
