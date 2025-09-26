From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: disable remaining dependents on libsoup_2_4
Date: Fri, 26 Sep 2025 12:16:02 +0000
Message-ID: <446325.rc2382236664@nixpkgs.nixlore.dev>
In-Reply-To: <446325.patch.c54246a7906e@nixpkgs.nixlore.dev>
References: <446325@nixpkgs.nixlore.dev> <446325.patch.c54246a7906e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446325#discussion_r2382236664
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1764,6 +1764,12 @@ with haskellLib;
>      unmarkBroken
>    ];
>  
> +  # Requires jsaddle-webkit2gtk to build outside of pkgsCross.ghjs

pkgsCross.ghcjs
