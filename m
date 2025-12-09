From: "bmyjacks" <bmyjacks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/chrony: add pool support
Date: Tue, 09 Dec 2025 06:39:14 +0000
Message-ID: <469195.rc2601298686@nixpkgs.nixlore.dev>
In-Reply-To: <469195.rc2601244110@nixpkgs.nixlore.dev>
References: <469195@nixpkgs.nixlore.dev> <469195.rc2601244110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469195#discussion_r2601298686
X-GitHub-Login: bmyjacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
> @@ -84,6 +96,20 @@ in
> [...]
> +          "iburst"
> +          "offline"
> +        ];
> +        description = ''
> +          Set option for pool directives.
> +
> +          Default is the same as server option. Use `iburst` to rapidly poll on
> +          startup. Use `offline` to prevent polling on startup.

My bad, it's been resolved in https://github.com/NixOS/nixpkgs/pull/469195/commits/5d9d6e777000badc5ca1108492f27e959aea10e7
