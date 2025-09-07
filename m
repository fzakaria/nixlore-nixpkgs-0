From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.compiler.ghc{8107{,Binary},928}: drop
Date: Sun, 07 Sep 2025 16:48:21 +0000
Message-ID: <440794.rc2328761317@nixpkgs.nixlore.dev>
In-Reply-To: <440794.patch.3b7e7e362b58@nixpkgs.nixlore.dev>
References: <440794@nixpkgs.nixlore.dev> <440794.patch.3b7e7e362b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440794#discussion_r2328761317
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -24,11 +24,11 @@
> [...]
> -- GHC 8.6 and its package set have been removed. It was only used to bootstrap GHC for powerpc64le, but this was probably broken anyway.
> -
>  - GHCJS 8.10, exposed via `haskell.compiler.ghcjs` and `haskell.compiler.ghcjs810`, has been removed. Downstream users should migrate their projects to the new JavaScript backend of GHC proper which can be used via `pkgsCross.ghcjs` from Nixpkgs. Haskell packaging code, like `haskellPackages.mkDerivation`, `ghcWithPackages` and `hoogleWithPackages`, also no longer supports GHCJS.
>  
> -- GHC 9.0 and its package set have been removed.
> +- GHC 8.10, 9.0, 9.2, and their package sets have been removed.
> +
> +- GHC 8.6 and its package set have been removed. It was only used to bootstrap GHC for powerpc64le, but this was probably broken anyway.

If we mention `powerpc64le` should we mention `armv7l` now as well?
