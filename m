From: "cassandracomar" <cassandracomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinnacle: init at 0.2.4
Date: Fri, 23 Jan 2026 23:36:07 +0000
Message-ID: <482695.rc2723183327@nixpkgs.nixlore.dev>
In-Reply-To: <482695.rc2722956647@nixpkgs.nixlore.dev>
References: <482695@nixpkgs.nixlore.dev> <482695.rc2722956647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482695#discussion_r2723183327
X-GitHub-Login: cassandracomar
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

user wants to populate the list themselves, usually. it's not strictly required -- the compositor works fine without the portals. it's other applications that may not work if the portals aren't set up to provide integration.
