From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dedupe-pylbfgs: fix tests
Date: Thu, 14 May 2026 22:12:31 +0000
Message-ID: <519894.c4455149045@nixpkgs.nixlore.dev>
In-Reply-To: <519894@nixpkgs.nixlore.dev>
References: <519894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519894#issuecomment-4455149045
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK makes sense! I'll swap it out once I'm back at my desk in a couple hours.

Good, because after double checking the documentation I think you were right not to use `fetchpatch2` 😅.

https://github.com/NixOS/nixpkgs/blob/8b02b3321b833b47da6fac4756b04ee4d8d2eb0c/pkgs/README.md?plain=1#L637-L638

I'm "reasonably sure that the used URL is stable", but you've done it by the book, I withdraw my nit.
