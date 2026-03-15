From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/voxinput: init at 1.0.0
Date: Sun, 15 Mar 2026 21:11:11 +0000
Message-ID: <475019.rc2937358067@nixpkgs.nixlore.dev>
In-Reply-To: <475019.patch.2c8ea428d073@nixpkgs.nixlore.dev>
References: <475019@nixpkgs.nixlore.dev> <475019.patch.2c8ea428d073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475019#discussion_r2937358067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/accessibility/voxinput.nix b/nixos/modules/services/accessibility/voxinput.nix
> @@ -0,0 +1,98 @@
> [...]
> +  options.services.voxinput = {
> +    enable = lib.mkEnableOption "VoxInput speech-to-text daemon and voice assistant";
> +
> +    package = lib.mkPackageOption pkgs "voxinput" { };
> +
> +    environment = lib.mkOption {
> +      default = { };
> +      type = lib.types.attrs;

We want to use a submodule to be able to be merged.
