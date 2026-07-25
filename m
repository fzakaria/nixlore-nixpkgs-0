From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc966: bootstrap natively on riscv64-linux
Date: Sat, 25 Jul 2026 13:50:31 +0000
Message-ID: <541587.c5078729183@nixpkgs.nixlore.dev>
In-Reply-To: <541587@nixpkgs.nixlore.dev>
References: <541587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541587#issuecomment-5078729183
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Iunno how much GHC releases < our default version are used. This is currently missing the condition branches for `ghc967` and `ghc984` to be buildable with the added riscv64 bootstrap compiler.

If GHCs < `ghc9103` aren't used for much / by many, then I also wouldn't mind bumping the debian bootstraps package to the current sid state (9.10.3-4). You'd then have to give me some days to finish the current world rebuild on my machine and test the version bump on powerpc64 though.

Other than that, the change to the debian bootstrap stuff seems fine to me. Leaving final approval to the Haskell ppl who'll have to put up with our exotic architectures :p.
