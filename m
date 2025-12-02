From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich-kiosk: init module
Date: Tue, 02 Dec 2025 18:20:50 +0000
Message-ID: <451977.rc2582335839@nixpkgs.nixlore.dev>
In-Reply-To: <451977.patch.a0f178530d93@nixpkgs.nixlore.dev>
References: <451977@nixpkgs.nixlore.dev> <451977.patch.a0f178530d93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451977#discussion_r2582335839
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich-kiosk.nix b/nixos/modules/services/web-apps/immich-kiosk.nix
> @@ -0,0 +1,165 @@
> [...]
> +  meta.maintainers = with lib.maintainers; [ tlvince ];
> +
> +  options.services.immich-kiosk = {
> +    enable = mkEnableOption "Immich Kiosk slideshow service";
> +
> +    package = mkPackageOption pkgs "immich-kiosk" { };
> +
> +    immichUrl = mkOption {

There is `settings.immich_url`.
```suggestion
```
