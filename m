From: "teatwig" <teatwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfire: update ecosystem to 0.11.0
Date: Wed, 26 Aug 2026 21:08:47 +0000
Message-ID: <492535.rc3866743949@nixpkgs.nixlore.dev>
In-Reply-To: <492535.patch.c4412d5c82d1@nixpkgs.nixlore.dev>
References: <492535@nixpkgs.nixlore.dev> <492535.patch.c4412d5c82d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492535#discussion_r3866743949
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix b/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix
> @@ -18,19 +18,20 @@
> [...]
> +  withPixdecorPlugin ? false,
>    withWayfireShadowsPlugin ? true,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "wayfire-plugins-extra";
> -  version = "0.10.0";
> +  version = "0.11.0-unstable-2026-07-17";

Looks like there is a 0.11.2 now. I haven't tried it but it looks like it fixes the issues with the pinned pixdecor version.
