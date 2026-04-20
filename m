From: "hey2022" <hey2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/espanso: add extraPackages option
Date: Mon, 20 Apr 2026 15:57:48 +0000
Message-ID: <511721.rc3111975692@nixpkgs.nixlore.dev>
In-Reply-To: <511721.rc3111221233@nixpkgs.nixlore.dev>
References: <511721@nixpkgs.nixlore.dev> <511721.rc3111221233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511721#discussion_r3111975692
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
> @@ -21,6 +21,11 @@ in
>        package = lib.mkPackageOption pkgs "espanso" {
>          example = "pkgs.espanso-wayland";
>        };
> +      extraPackages = lib.mkOption {
> +        type = lib.types.listOf lib.types.package;

Thanks, I can't believe I missed that.
