From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Fri, 24 Oct 2025 21:32:22 +0000
Message-ID: <445672.rc2462034938@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2454423683@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2454423683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2462034938
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -513,15 +513,25 @@ let
> [...]
> -          # Cross compilation of GHC
> -          haskell.compiler = {
> -            inherit (packagePlatforms pkgs.pkgsCross.aarch64-multiplatform.haskell.compiler)
> -              # Latest GHC we are able to cross-compile. Uses NCG backend.
> -              ghc948
> -              ;
> -          };
> -        };

Oh it's for a cross-compiled GHC, not a cross-compiling one. 
Guess my brain added a "with" at the end of the sentence.
Should be fixed now
