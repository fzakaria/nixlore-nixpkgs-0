From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: choose default versions in centralised way
Date: Fri, 09 Jan 2026 21:00:58 +0000
Message-ID: <475335.rc2677612744@nixpkgs.nixlore.dev>
In-Reply-To: <475335.patch.fda37a6db0a4@nixpkgs.nixlore.dev>
References: <475335@nixpkgs.nixlore.dev> <475335.patch.fda37a6db0a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475335#discussion_r2677612744
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -60,6 +60,15 @@ let
> [...]
>  
> +  # Note the Nixpkgs default version is chosen in all-packages.nix.
> +  chooseDefaultVersions = sets: {
> +    ghc94 = sets.ghc948;
> +    ghc96 = sets.ghc967;
> +    ghc98 = sets.ghc984;
> +    ghc910 = sets.ghc9103;
> +    ghc912 = sets.ghc9122;

Maybe we should add a comment to the 9.12.2 line on why this is not 9.12.3, yet.
