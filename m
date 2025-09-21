From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nebula: enable reloadable configuration
Date: Sun, 21 Sep 2025 07:26:31 +0000
Message-ID: <444668.rc2366029361@nixpkgs.nixlore.dev>
In-Reply-To: <444668.patch.e87f4c21117c@nixpkgs.nixlore.dev>
References: <444668@nixpkgs.nixlore.dev> <444668.patch.e87f4c21117c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444668#discussion_r2366029361
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -313,6 +334,16 @@ in
>        ) enabledNetworks
>      );
>  
> +    environment.etc = lib.mkMerge (
> +      lib.mapAttrsToList (netName: netCfg: {
> +        "nebula/${netName}-nebula.yml" = {

Same.
