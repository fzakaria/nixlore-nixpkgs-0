From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] kdePackages.kdenlive: add darwin support
Date: Sun, 09 Aug 2026 05:22:15 +0000
Message-ID: <550592.rc3742739742@nixpkgs.nixlore.dev>
In-Reply-To: <550592.patch.2e697bce7638@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev> <550592.patch.2e697bce7638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592#discussion_r3742739742
X-GitHub-Login: K900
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

Are these actually failing to build or did you just put it on the ones you didn't test?
