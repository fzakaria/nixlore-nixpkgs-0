From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/power-management: add bootCommands and pre-shutdown hooks
Date: Mon, 24 Nov 2025 08:48:21 +0000
Message-ID: <447426.rc2555197662@nixpkgs.nixlore.dev>
In-Reply-To: <447426.rc2553700806@nixpkgs.nixlore.dev>
References: <447426@nixpkgs.nixlore.dev> <447426.rc2553700806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447426#discussion_r2555197662
X-GitHub-Login: kajusnau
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

I replaced the `powerUpCommands` example simply because it was exactly the same as `powerDownCommands`.
This example is still valid.
