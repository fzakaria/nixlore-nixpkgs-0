From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add nautilus to systemPackages
Date: Sun, 16 Nov 2025 03:59:26 +0000
Message-ID: <461501.rc2531169018@nixpkgs.nixlore.dev>
In-Reply-To: <461501.patch.ac518ed16b15@nixpkgs.nixlore.dev>
References: <461501@nixpkgs.nixlore.dev> <461501.patch.ac518ed16b15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461501#discussion_r2531169018
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
> @@ -12,12 +12,22 @@ in
>      enable = lib.mkEnableOption "Niri, a scrollable-tiling Wayland compositor";
>  
>      package = lib.mkPackageOption pkgs "niri" { };
> +
> +    useNautilus = lib.mkEnableOption "Nautilus" // {

```suggestion
    useNautilus = lib.mkEnableOption "Nautilus as file-chooser for xdg-desktop-portal-gnome" // {
```
