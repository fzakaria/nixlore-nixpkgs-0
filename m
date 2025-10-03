From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add xwayland-satellite option
Date: Fri, 03 Oct 2025 18:27:07 +0000
Message-ID: <442948.rc2402931474@nixpkgs.nixlore.dev>
In-Reply-To: <442948.patch.71ba0309fafb@nixpkgs.nixlore.dev>
References: <442948@nixpkgs.nixlore.dev> <442948.patch.71ba0309fafb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442948#discussion_r2402931474
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri/xwayland-satellite.nix b/nixos/modules/programs/wayland/niri/xwayland-satellite.nix
> @@ -0,0 +1,27 @@
> [...]
> +  ...
> +}:
> +let
> +  cfg = config.programs.niri.xwayland-satellite;
> +in
> +{
> +  options.programs.niri.xwayland-satellite = {
> +    enable = lib.mkEnableOption "xwayland-satellite for Niri" // {

nitpick: [niri is canonically lower-case](https://github.com/YaLTeR/niri/blob/ba6e5e082a79901dc89b0d49c5da1b769d652aec/docs/wiki/Name-and-Logo.md?plain=1#L1). we already violate that style [here](https://github.com/HigherOrderLogic/nixpkgs/blob/1d4d362a83548ad2d52571226915ce2fc5562a44/nixos/modules/programs/wayland/niri/default.nix#L12) though, so :shrug:
