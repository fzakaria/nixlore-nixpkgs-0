From: "lebensterben" <lebensterben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: remove
Date: Thu, 05 Feb 2026 22:11:23 +0000
Message-ID: <487308.c3856568242@nixpkgs.nixlore.dev>
In-Reply-To: <487308@nixpkgs.nixlore.dev>
References: <487308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487308#issuecomment-3856568242
X-GitHub-Login: lebensterben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, just turn on `meta.broken`. and write the explanation in comment that it's partially working on latest nvim and upstream hasn't been active for 8 months by Jan 2026.

we could revisit this one day to remove the broken status or remove the package, depends on upstream.

alternatively, if other maintainers want to remove this package directly I'd also be okay.

---

references:

https://github.com/NixOS/nixpkgs/blob/60dbab5d04ffce502b6cfb21a89c2d2fb2c3deb3/doc/stdenv/meta.chapter.md?plain=1#L154
