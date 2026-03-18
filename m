From: "richiejp" <richiejp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/voxinput: init at 1.0.0
Date: Wed, 18 Mar 2026 09:46:57 +0000
Message-ID: <475019.rc2952166437@nixpkgs.nixlore.dev>
In-Reply-To: <475019.rc2937358067@nixpkgs.nixlore.dev>
References: <475019@nixpkgs.nixlore.dev> <475019.rc2937358067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475019#discussion_r2952166437
X-GitHub-Login: richiejp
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

I reverted it to what it was before and created a test to make sure that it can be merged: https://github.com/NixOS/nixpkgs/pull/475019/changes#diff-d958d9a49666f163331f9c7c3feaa549540a5168145530e93c36c6763a9b5b2aR14
