From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Thu, 18 Sep 2025 15:04:11 +0000
Message-ID: <439258.rc2359771875@nixpkgs.nixlore.dev>
In-Reply-To: <439258.rc2359675357@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.rc2359675357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2359771875
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -82,6 +83,8 @@ in
>  
>        ghc963Binary = callPackage ../development/compilers/ghc/9.6.3-binary.nix { };
>  
> +      ghc966Binary = callPackage ../development/compilers/ghc/9.6.6-binary.nix { };

ACK, will do the rename once I've checked off everything else.
