From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] kdePackages.kdenlive: add darwin support
Date: Sun, 09 Aug 2026 12:54:19 +0000
Message-ID: <550592.rc3743854938@nixpkgs.nixlore.dev>
In-Reply-To: <550592.rc3742739742@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev> <550592.rc3742739742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592#discussion_r3743854938
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/baloo/default.nix b/pkgs/kde/frameworks/baloo/default.nix
> @@ -15,4 +16,6 @@ mkKdeDerivation {
>      qtdeclarative
>      lmdb
>    ];
> +
> +  meta.badPlatforms = lib.platforms.darwin;

They all either fail to build or fail to eval
