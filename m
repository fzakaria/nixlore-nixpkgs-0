From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: Apply patches to fix PPC64 ELFv2 support
Date: Tue, 18 Nov 2025 14:03:51 +0000
Message-ID: <462247.c3547783494@nixpkgs.nixlore.dev>
In-Reply-To: <462247@nixpkgs.nixlore.dev>
References: <462247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462247#issuecomment-3547783494
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should target staging going by the "5001+" rebuilds label

Yepyep, I'll fix that before undrafting. I just don't have the spoons for this rn, so it'll take abit. Hence, draft.

> As in, patch fails?

Fails to apply, yeah.

---

Edit:

> 9.10 is the default anyway (which is why this causes so many rebuilds) so I think the few if any people people wanting this platform/ghc can just update ghc

Actually, 9.4 is kind of being used for testing cross-compilation of GHC, and *maybe* future bootstrapping of our GHCs via tarballs of cross-compiled static GHC builds. On powerpc64 that GHC would *have* to be ELFv2.
