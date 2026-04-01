From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.cabal2nix-unstable: 2026-01-25 -> 2026-03-07
Date: Wed, 01 Apr 2026 07:47:09 +0000
Message-ID: <494199.rc3020397605@nixpkgs.nixlore.dev>
In-Reply-To: <494199.rc3016624243@nixpkgs.nixlore.dev>
References: <494199@nixpkgs.nixlore.dev> <494199.rc3016624243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494199#discussion_r3020397605
X-GitHub-Login: wolfgangwalther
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

Ah, right, thanks. That and doing the same for `distribution-nixpkgs` and `hackage-db` to avoid multiple versions of Cabal in the closure.
