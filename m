From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: disable remaining dependents on libsoup_2_4
Date: Sun, 28 Sep 2025 19:15:10 +0000
Message-ID: <446325.rc2386282449@nixpkgs.nixlore.dev>
In-Reply-To: <446325.rc2382236664@nixpkgs.nixlore.dev>
References: <446325@nixpkgs.nixlore.dev> <446325.rc2382236664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446325#discussion_r2386282449
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1764,6 +1764,12 @@ with haskellLib;
>      unmarkBroken
>    ];
>  
> +  # Requires jsaddle-webkit2gtk to build outside of pkgsCross.ghjs

Done.
