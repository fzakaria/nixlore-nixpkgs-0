From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluetooth: add bluez experimental option
Date: Sat, 22 Aug 2026 20:40:13 +0000
Message-ID: <551512.rc3836966719@nixpkgs.nixlore.dev>
In-Reply-To: <551512.patch.07bcb4108309@nixpkgs.nixlore.dev>
References: <551512@nixpkgs.nixlore.dev> <551512.patch.07bcb4108309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551512#discussion_r3836966719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
> @@ -54,6 +54,8 @@ in
>  
>        hsphfpd.enable = mkEnableOption "support for hsphfpd[-prototype] implementation";
>  
> +      experimental.enable = mkEnableOption "support for experimental D-Bus interfaces";

Can we move this into settings?

I have this set ``settings.General.Experimental`` with ``package = pkgs.bluez5-experimental;`` for hass which seems to work already. Not sure if we even need the `--experimental` flag.
