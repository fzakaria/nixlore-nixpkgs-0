From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add xwayland-satellite option
Date: Sun, 14 Sep 2025 17:49:08 +0000
Message-ID: <442948.rc2347464435@nixpkgs.nixlore.dev>
In-Reply-To: <442948.patch.71ba0309fafb@nixpkgs.nixlore.dev>
References: <442948@nixpkgs.nixlore.dev> <442948.patch.71ba0309fafb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442948#discussion_r2347464435
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
> @@ -12,12 +12,21 @@ in
>      enable = lib.mkEnableOption "Niri, a scrollable-tiling Wayland compositor";
>  
>      package = lib.mkPackageOption pkgs "niri" { };
> +
> +    xwaylandSatellite = {
> +      enable = lib.mkEnableOption "Enable xwayland-satellite for Niri";

this will be generated as `Whether to enable Enable...`
```suggestion
      enable = lib.mkEnableOption "xwayland-satellite for Niri";
```
