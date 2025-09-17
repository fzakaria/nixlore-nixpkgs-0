From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Wed, 17 Sep 2025 22:11:44 +0000
Message-ID: <433154.rc2356897280@nixpkgs.nixlore.dev>
In-Reply-To: <433154.rc2356698679@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.rc2356698679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2356897280
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/nixos-init.nix b/nixos/modules/system/activation/nixos-init.nix
> @@ -0,0 +1,31 @@
> [...]
> +in
> +{
> +  options.system.nixos-init = {
> +    enable = lib.mkEnableOption ''
> +      nixos-init, a system for bashless initialization.
> +
> +      This doesn't use any `activationScripts`. Anything set in these options is
> +      a no-op here.

We could remove a whole bunch of activation script entries once we move to systemd-initrd + nixos-init as the only supported way to boot nixos though.
