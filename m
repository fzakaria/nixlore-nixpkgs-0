From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.compiler.ghc{8107{,Binary},928}: drop
Date: Sun, 07 Sep 2025 15:36:51 +0000
Message-ID: <440794.rc2328734114@nixpkgs.nixlore.dev>
In-Reply-To: <440794.rc2328602368@nixpkgs.nixlore.dev>
References: <440794@nixpkgs.nixlore.dev> <440794.rc2328602368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440794#discussion_r2328734114
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -591,12 +581,6 @@ let
> [...]
>        nix-paths = released;
>        titlecase = released;
> -      ghc-api-compat = [
> -        compilerNames.ghc8107
> -      ];
> -      ghc-bignum = [
> -        compilerNames.ghc8107
> -      ];

Done.
