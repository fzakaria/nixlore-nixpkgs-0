From: "ulysses4ever" <ulysses4ever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{liquidhaskell, liquidhaskell-boot, liquid-fixpoint, smtlib-backends-process, smtlib-backends-tests}: unbreak
Date: Tue, 19 Aug 2025 17:40:29 +0000
Message-ID: <433722.c3201626077@nixpkgs.nixlore.dev>
In-Reply-To: <433722@nixpkgs.nixlore.dev>
References: <433722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433722#issuecomment-3201626077
X-GitHub-Login: ulysses4ever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was browsing the patch once again to make sure that no leftover issues are there and stumbled upon the hackage-packages.nix diff: somehow it includes both `liquidhaskell` and `liquidhaskell_0_9_12_2`. I specified the version in `main.yml` to be 0.9.10.*, so why would it add 0.9.12.2 as well? That one won't build with GHC 9.10 that's currently used here (it will only with 9.12). Same for liquidhaskell-boot.
