From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.ghc{94,96,98}.ghc-lib-parser: fix eval
Date: Tue, 05 Aug 2025 10:25:20 +0000
Message-ID: <431006.rc2253909779@nixpkgs.nixlore.dev>
In-Reply-To: <431006.rc2253889907@nixpkgs.nixlore.dev>
References: <431006@nixpkgs.nixlore.dev> <431006.rc2253889907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431006#discussion_r2253909779
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
> @@ -59,6 +59,9 @@ self: super: {
>    # Becomes a core package in GHC >= 9.10
>    os-string = doDistribute self.os-string_2_0_7;
>  
> +  # Becomes a core package in GHC >= 9.10

Adjusted the comments.
