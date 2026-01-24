From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinnacle: init at 0.2.4
Date: Sat, 24 Jan 2026 02:48:21 +0000
Message-ID: <482695.rc2723483950@nixpkgs.nixlore.dev>
In-Reply-To: <482695.rc2722956647@nixpkgs.nixlore.dev>
References: <482695@nixpkgs.nixlore.dev> <482695.rc2722956647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482695#discussion_r2723483950
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/pinnacle.nix b/nixos/modules/programs/wayland/pinnacle.nix
> @@ -0,0 +1,63 @@
> [...]
> +    package = mkPackageOption pkgs "pinnacle" {
> +      default = "pinnacle";
> +      example = "pkgs.pinnacle";
> +      extraDescription = "package containing the pinnacle server binary";
> +    };
> +    xdg-portals.enable = mkEnableOption ''
> +      enable xdg-portals for pinnacle
> +    '';

Okay, fine for me, but please replace the multiline string with a single line one to make the templating of the option description correct.
