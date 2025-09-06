From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc865Binary: drop
Date: Sat, 06 Sep 2025 13:12:36 +0000
Message-ID: <440400.rc2327361556@nixpkgs.nixlore.dev>
In-Reply-To: <440400.patch.b138d0aec792@nixpkgs.nixlore.dev>
References: <440400@nixpkgs.nixlore.dev> <440400.patch.b138d0aec792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440400#discussion_r2327361556
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -374,13 +325,6 @@ in
>        bh = buildPackages.haskell;
>      in
>      {
> -
> -      ghc865Binary = callPackage ../development/haskell-modules {
> -        buildHaskellPackages = bh.packages.ghc865Binary;
> -        ghc = bh.compiler.ghc865Binary;
> -        compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-8.6.x.nix { };

Don't forget to delete this file as well.
