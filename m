From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc-typelits-natnormalise: jailbreak and patch tests
Date: Wed, 13 Aug 2025 07:35:15 +0000
Message-ID: <432513.rc2272350094@nixpkgs.nixlore.dev>
In-Reply-To: <432513.rc2265276528@nixpkgs.nixlore.dev>
References: <432513@nixpkgs.nixlore.dev> <432513.rc2265276528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432513#discussion_r2272350094
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
> @@ -83,6 +83,15 @@ in
>    ormolu = doDistribute self.ormolu_0_7_7_0;
>    stylish-haskell = doDistribute self.stylish-haskell_0_15_0_1;
>  
> +  # 2025-08-10: Tests fail, but fix is not released yet https://github.com/clash-lang/ghc-typelits-natnormalise/issues/89

nixpkgs fetchpatch has arguments to ignore certain files from the patch. Makes total sense that CI config is not part of the hackage tarball.
