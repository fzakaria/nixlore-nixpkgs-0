From: "teatwig" <teatwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfire: update ecosystem to 0.11.0
Date: Mon, 04 May 2026 17:27:13 +0000
Message-ID: <492535.rc3183277704@nixpkgs.nixlore.dev>
In-Reply-To: <492535.patch.c4412d5c82d1@nixpkgs.nixlore.dev>
References: <492535@nixpkgs.nixlore.dev> <492535.patch.c4412d5c82d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492535#discussion_r3183277704
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/wf-shell.nix b/pkgs/applications/window-managers/wayfire/wf-shell.nix
> @@ -25,28 +33,43 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      ninja
>      pkg-config
>      wayland-scanner
> +    vala
> +    gobject-introspection
>    ];
>  
>    buildInputs = [

I also needed libgbm for wf-shell to build.
