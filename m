From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.38 -> Nightly 2026-09-13; ghc: 9.10.3 -> 9.12.5-rc3
Date: Sun, 14 Jun 2026 13:15:00 +0000
Message-ID: <521260.c4701860223@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-4701860223
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The interesting bit is that for nixpkgs it might actually be a possible way forward to revert the patch in the compiler, too, because nixpkgs mostly doesn’t suffer from the bug because it always ships a fitting Libc. But of course if someone used a globally installed cabal-install bindist with nixpkgs GHC, the issue might occur as well. 
yeah. I do not recommend it i guess. Best would be to patch cabal-install appropriately until 3.18 is released.
