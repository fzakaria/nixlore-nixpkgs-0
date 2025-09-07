From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.compiler.ghc{8107{,Binary},928}: drop
Date: Sun, 07 Sep 2025 09:51:31 +0000
Message-ID: <440794.rc2328601543@nixpkgs.nixlore.dev>
In-Reply-To: <440794.patch.3b7e7e362b58@nixpkgs.nixlore.dev>
References: <440794@nixpkgs.nixlore.dev> <440794.patch.3b7e7e362b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440794#discussion_r2328601543
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -591,12 +581,6 @@ let
>        language-nix = released;
>        nix-paths = released;
>        titlecase = released;
> -      ghc-api-compat = [
> -        compilerNames.ghc8107
> -      ];

This should remove `ghc-api-compat == 8.10.7` from `pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml` (and then run `maintainers/scripts/haskell/regenerate-hackage-packages.sh --fast`)
