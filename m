From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/power-management: add bootCommands and pre-shutdown hooks
Date: Sun, 23 Nov 2025 01:55:25 +0000
Message-ID: <447426.rc2553700806@nixpkgs.nixlore.dev>
In-Reply-To: <447426.patch.59aab770201b@nixpkgs.nixlore.dev>
References: <447426@nixpkgs.nixlore.dev> <447426.patch.59aab770201b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447426#discussion_r2553700806
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
> @@ -41,10 +50,10 @@ in
> [...]
> -      powerDownCommands = lib.mkOption {
> -        type = lib.types.lines;
> +      powerDownCommands = mkOption {
> +        type = types.lines;
>          default = "";
> -        example = lib.literalExpression ''
> +        example = literalExpression ''
>            "''${pkgs.hdparm}/sbin/hdparm -B 255 /dev/sda"

If we replaced the example for powerUpCommands, should we not also replace this one?
