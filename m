From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.ghc{94,96,98}.ghc-lib-parser: fix eval
Date: Tue, 05 Aug 2025 10:18:35 +0000
Message-ID: <431006.rc2253893581@nixpkgs.nixlore.dev>
In-Reply-To: <431006.patch.36dd2b38c5c5@nixpkgs.nixlore.dev>
References: <431006@nixpkgs.nixlore.dev> <431006.patch.36dd2b38c5c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431006#discussion_r2253893581
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
> @@ -193,6 +196,9 @@ in
>  
>    # A given major version of ghc-exactprint only supports one version of GHC.
>    ghc-exactprint = addBuildDepend self.extra super.ghc-exactprint_1_7_1_0;
> +
> +  ghc-lib-parser = doDistribute self.ghc-lib-parser_9_10_2_20250515;

Not yet sure what to do with the ghc-lib* packages, hence I haven't really touched it. We'll probably have to decide based on whether things (HLS, formatters, hlint, …) build with this version or another one.
