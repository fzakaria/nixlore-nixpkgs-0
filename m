From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.compiler.ghc{8107{,Binary},928}: drop
Date: Sun, 07 Sep 2025 09:45:58 +0000
Message-ID: <440794.rc2328599590@nixpkgs.nixlore.dev>
In-Reply-To: <440794.patch.3b7e7e362b58@nixpkgs.nixlore.dev>
References: <440794@nixpkgs.nixlore.dev> <440794.patch.3b7e7e362b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440794#discussion_r2328599590
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -285,6 +247,7 @@ in
>          );
>      }
>      // pkgs.lib.optionalAttrs config.allowAliases {
> +      ghc810 = throw "'haskell.compiler.ghc810' has been removed."; # Added 2025-09-07
>        ghcjs = throw "'haskell.compiler.ghcjs' has been removed. Please use 'pkgsCross.ghcjs' instead."; # Added 2025-09-06
>        ghcjs810 = throw "'haskell.compiler.ghcjs810' has been removed. Please use 'pkgsCross.ghcjs' instead."; # Added 2025-09-06

Let's add aliases for `interger-simple` as well. I had this in my local branch:

```
      integer-simple = "All GHC versions with integer-simple support have been removed."; # Added 2025-09-06
```

(maybe you can add an alias for `ghc90` here, too - I forgot this in the other PR and only added it for `.packages.`, not `.compiler.`..)
