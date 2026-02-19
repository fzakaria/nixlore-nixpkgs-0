From: "richiejp" <richiejp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/voxinput: init at 1.0.0
Date: Thu, 19 Feb 2026 09:44:35 +0000
Message-ID: <475019.rc2826643045@nixpkgs.nixlore.dev>
In-Reply-To: <475019.rc2825365618@nixpkgs.nixlore.dev>
References: <475019@nixpkgs.nixlore.dev> <475019.rc2825365618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475019#discussion_r2826643045
X-GitHub-Login: richiejp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/accessibility/voxinput.nix b/nixos/modules/services/accessibility/voxinput.nix
> @@ -0,0 +1,74 @@
> [...]
> +  options.services.voxinput = {
> +    enable = lib.mkEnableOption "VoxInput speech-to-text daemon";
> +
> +    package = lib.mkPackageOption pkgs "voxinput" { };
> +
> +    environment = lib.mkOption {
> +      default = { };
> +      type = lib.types.attrsOf lib.types.str;

Thanks, I just changed it to lib.types.attrs the same as other modules use for env vars.
