From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.compiler.ghc{8107{,Binary},928}: drop
Date: Sun, 07 Sep 2025 09:47:20 +0000
Message-ID: <440794.rc2328599991@nixpkgs.nixlore.dev>
In-Reply-To: <440794.patch.3b7e7e362b58@nixpkgs.nixlore.dev>
References: <440794@nixpkgs.nixlore.dev> <440794.patch.3b7e7e362b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440794#discussion_r2328599991
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -426,6 +358,7 @@ in
>          );
>      }
>      // pkgs.lib.optionalAttrs config.allowAliases {
> +      ghc810 = throw "'haskell.packages.ghc810' has been removed."; # Added 2025-09-07
>        ghcjs = throw "'haskell.packages.ghcjs' has been removed. Please use 'pkgsCross.ghcjs' instead."; # Added 2025-09-06
>        ghcjs810 = throw "'haskell.packages.ghcjs810' has been removed. Please use 'pkgsCross.ghcjs' instead."; # Added 2025-09-06

Same here (alias for integer-simple).
