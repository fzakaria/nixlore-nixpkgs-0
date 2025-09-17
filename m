From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensordict: 0.9.1 -> 0.10.0
Date: Wed, 17 Sep 2025 22:24:12 +0000
Message-ID: <441191.rc2356918502@nixpkgs.nixlore.dev>
In-Reply-To: <441191.rc2356887583@nixpkgs.nixlore.dev>
References: <441191@nixpkgs.nixlore.dev> <441191.rc2356887583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441191#discussion_r2356918502
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
> @@ -64,33 +73,46 @@
> [...]
>      packaging
>      tensordict
> +    pyvers
>      torch
>    ];
>  
>    optional-dependencies = {
>      atari = gymnasium.optional-dependencies.atari;

Done.
