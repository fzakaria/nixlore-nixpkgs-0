From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mpv: import from home-manager
Date: Fri, 27 Feb 2026 23:31:28 +0000
Message-ID: <484501.rc2866631133@nixpkgs.nixlore.dev>
In-Reply-To: <484501.patch.274c0aacb2e0@nixpkgs.nixlore.dev>
References: <484501@nixpkgs.nixlore.dev> <484501.patch.274c0aacb2e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484501#discussion_r2866631133
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mpv.nix b/nixos/modules/programs/mpv.nix
> @@ -0,0 +1,265 @@
> [...]
> +{
> +  options = {
> +    programs.mpv = {
> +      enable = lib.mkEnableOption "mpv";
> +
> +      package = lib.mkPackageOption pkgs "mpv" {
> +        example = ''
> +          pkgs.mpv.override (prev: {

I had to fix this example as the one in home-manager doesn't make much sense.
