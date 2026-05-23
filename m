From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scx-loader: init scx-loader at 1.1.1
Date: Sat, 23 May 2026 18:16:23 +0000
Message-ID: <483360.rc3293295489@nixpkgs.nixlore.dev>
In-Reply-To: <483360.rc3292501443@nixpkgs.nixlore.dev>
References: <483360@nixpkgs.nixlore.dev> <483360.rc3292501443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483360#discussion_r3293295489
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/scx/default.nix b/pkgs/os-specific/linux/scx/default.nix
> @@ -5,6 +5,7 @@
>  
>  lib.mapAttrs (name: scheduler: callPackage scheduler { }) {
>    cscheds = import ./scx_cscheds.nix;
> -  rustscheds = import ./scx_rustscheds.nix;
>    full = import ./scx_full.nix;
> +  loader = import ./scx_loader.nix;

So `scx-loader` is not part of schedulers, please remove it from the `pkgs/os-specific/linux/scx` directory and place it in the correct path.
