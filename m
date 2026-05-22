From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adw-bluetooth: 1.0.0 -> 1.1.0, init NixOS module
Date: Fri, 22 May 2026 23:41:06 +0000
Message-ID: <522931.rc3291639400@nixpkgs.nixlore.dev>
In-Reply-To: <522931.patch.a875214e7d21@nixpkgs.nixlore.dev>
References: <522931@nixpkgs.nixlore.dev> <522931.patch.a875214e7d21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522931#discussion_r3291639400
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/adw-bluetooth.nix b/nixos/modules/services/desktops/adw-bluetooth.nix
> @@ -0,0 +1,33 @@
> [...]
> +let
> +  cfg = config.services.adw-bluetooth;
> +in
> +{
> +  meta.maintainers = with lib.maintainers; [ ezratweaver ];
> +
> +  options.services.adw-bluetooth = {
> +    enable = lib.mkEnableOption "Adwaita Bluetooth daemon";

Please add and use a package option.
