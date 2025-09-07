From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.compiler.ghc{8107{,Binary},928}: drop
Date: Sun, 07 Sep 2025 15:36:55 +0000
Message-ID: <440794.rc2328734249@nixpkgs.nixlore.dev>
In-Reply-To: <440794.rc2328602644@nixpkgs.nixlore.dev>
References: <440794@nixpkgs.nixlore.dev> <440794.rc2328602644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440794#discussion_r2328734249
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -125,7 +125,7 @@ in
>          llvmPackages = pkgs.llvmPackages_15;
>        };
>        ghc967 = callPackage ../development/compilers/ghc/9.6.7.nix {
> -        bootPkgs = bb.packages.ghc924Binary;
> +        bootPkgs = bb.packages.ghc948Binary;

Split out.
