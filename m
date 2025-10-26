From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alacritty-graphics: 0.16.0 -> 0.16.1; add afh as maintainer
Date: Sun, 26 Oct 2025 12:43:45 +0000
Message-ID: <455603.rc2463776767@nixpkgs.nixlore.dev>
In-Reply-To: <455603.rc2463175730@nixpkgs.nixlore.dev>
References: <455603@nixpkgs.nixlore.dev> <455603.rc2463175730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455603#discussion_r2463776767
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alacritty/package.nix b/pkgs/by-name/al/alacritty/package.nix
> @@ -44,7 +44,7 @@ let
>  in
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "alacritty";
> -  version = if !withGraphics then "0.16.1" else "0.16.0-graphics";
> +  version = if !withGraphics then "0.16.1" else "0.16.1-graphics";

Happy to report that the update script works. Tested using the following command, which updated the appropriate version for the package:

```
nix-shell maintainers/scripts/update.nix --argstr package alacritty
nix-shell maintainers/scripts/update.nix --argstr package alacritty-graphics
```
