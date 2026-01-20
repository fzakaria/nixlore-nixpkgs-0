From: "non-bin" <non-bin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/homepage-dashboard: Allow multiple environmentFiles
Date: Tue, 20 Jan 2026 06:38:51 +0000
Message-ID: <471565.rc2706961946@nixpkgs.nixlore.dev>
In-Reply-To: <471565.rc2706864319@nixpkgs.nixlore.dev>
References: <471565@nixpkgs.nixlore.dev> <471565.rc2706864319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471565#discussion_r2706961946
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
> @@ -41,18 +49,18 @@ in
>          '';
>        };
>  
> -      environmentFile = lib.mkOption {
> -        type = lib.types.str;
> +      environmentFiles = lib.mkOption {
> +        type = lib.types.listOf lib.types.str;

`path` does sound better, I was just trying to change as little as possible so I left it
