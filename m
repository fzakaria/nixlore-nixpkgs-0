From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfie: fix license
Date: Mon, 05 Jan 2026 15:24:22 +0000
Message-ID: <477179.rc2661876727@nixpkgs.nixlore.dev>
In-Reply-To: <477179.rc2661861923@nixpkgs.nixlore.dev>
References: <477179@nixpkgs.nixlore.dev> <477179.rc2661861923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477179#discussion_r2661876727
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gf/gfie/package.nix b/pkgs/by-name/gf/gfie/package.nix
> @@ -40,12 +40,11 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    meta = {
> -    description = "Powerful open source image editor, especially suitable for creating icons, cursors, animations and icon libraries";
> +    description = "Powerful proprietary image editor, especially suitable for creating icons, cursors, animations and icon libraries";
>      homepage = "https://greenfishsoftware.org/gfie.php";
> -    license = with lib.licenses; [ gpl3 ];
> +    license = with lib.licenses; [ unfreeRedistributable ];

It's unfree because the license is unfree. Even if the source code is available, it's still unfree.
