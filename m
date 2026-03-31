From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.cabal2nix-unstable: 2026-01-25 -> 2026-03-07
Date: Tue, 31 Mar 2026 20:20:42 +0000
Message-ID: <494199.rc3018170371@nixpkgs.nixlore.dev>
In-Reply-To: <494199.rc3016624243@nixpkgs.nixlore.dev>
References: <494199@nixpkgs.nixlore.dev> <494199.rc3016624243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494199#discussion_r3018170371
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -143,6 +143,8 @@ with haskellLib;
>  
>          cabal-install-solver = super.cabal-install-solver.overrideScope cabalInstallOverlay;
>  
> +        cabal2nix-unstable = super.cabal2nix-unstable.overrideScope cabalInstallOverlay;
> +

`cabal2nix-unstable` needs to be added to the inherit at the end, I believe.
