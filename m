From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alacritty-graphics: 0.16.0 -> 0.16.1; add afh as maintainer
Date: Sun, 26 Oct 2025 13:18:43 +0000
Message-ID: <455603.rc2463810034@nixpkgs.nixlore.dev>
In-Reply-To: <455603.rc2463175730@nixpkgs.nixlore.dev>
References: <455603@nixpkgs.nixlore.dev> <455603.rc2463175730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455603#discussion_r2463810034
X-GitHub-Login: r-vdp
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

Yeah and the whole point is to have two separate versions, since we don't want the regular package to be held back by the graphics fork.
