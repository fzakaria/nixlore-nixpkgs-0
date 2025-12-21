From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc9141: init at 9.14.1
Date: Sun, 21 Dec 2025 20:22:25 +0000
Message-ID: <463978.rc2638083094@nixpkgs.nixlore.dev>
In-Reply-To: <463978.rc2553106115@nixpkgs.nixlore.dev>
References: <463978@nixpkgs.nixlore.dev> <463978.rc2553106115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463978#discussion_r2638083094
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -134,6 +134,15 @@ in
>          inherit buildTargetLlvmPackages llvmPackages;
>        };
>        ghc912 = compiler.ghc9122;
> +      ghc9141 = callPackage ../development/compilers/ghc/9.14.1.nix {
> +        bootPkgs =
> +          # No suitable bindist packaged yet
> +          bb.packages.ghc9103;

What was the result of that? Did it not work with bootstrapping from `ghc984Binary`?
