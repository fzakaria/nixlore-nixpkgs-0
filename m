From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.native-bignum: exclude recurseForDerivations
Date: Fri, 05 Sep 2025 10:17:26 +0000
Message-ID: <440347.rc2324689262@nixpkgs.nixlore.dev>
In-Reply-To: <440347.patch.2f336e2a073d@nixpkgs.nixlore.dev>
References: <440347@nixpkgs.nixlore.dev> <440347.patch.2f336e2a073d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440347#discussion_r2324689262
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -10,8 +10,6 @@
>  let
>    # These are attributes in compiler that support integer-simple.
>    integerSimpleIncludes = [
> -    "ghc88"
> -    "ghc884"

Just double checked, `ghc884` was removed in #268509. That's certainly no problem to backport this cleanup along to release-25.05.
