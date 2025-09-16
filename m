From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add xwayland-satellite option
Date: Tue, 16 Sep 2025 01:03:10 +0000
Message-ID: <442948.rc2350420385@nixpkgs.nixlore.dev>
In-Reply-To: <442948.patch.71ba0309fafb@nixpkgs.nixlore.dev>
References: <442948@nixpkgs.nixlore.dev> <442948.patch.71ba0309fafb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442948#discussion_r2350420385
X-GitHub-Login: sodiboo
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

usually, we don't camel-case names of packages? see: `services.nix-serve` and `services.zram-generator` as two random examples.
```suggestion
    xwayland-satellite = {
```
