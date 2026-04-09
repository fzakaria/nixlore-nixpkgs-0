From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.13.0 -> 0.15.0, shadps4-qtlauncher: init at 224
Date: Thu, 09 Apr 2026 17:39:32 +0000
Message-ID: <474696.rc3059634749@nixpkgs.nixlore.dev>
In-Reply-To: <474696.patch.9e945edf7f10@nixpkgs.nixlore.dev>
References: <474696@nixpkgs.nixlore.dev> <474696.patch.9e945edf7f10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474696#discussion_r3059634749
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
> @@ -149,9 +134,9 @@ gcc14Stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>      install -D -t $out/bin shadps4
> -    install -Dm644 $src/.github/shadps4.png $out/share/icons/hicolor/512x512/apps/net.shadps4.shadPS4.png
> -    install -Dm644 -t $out/share/applications $src/dist/net.shadps4.shadPS4.desktop
> -    install -Dm644 -t $out/share/metainfo $src/dist/net.shadps4.shadPS4.metainfo.xml
> +    install -Dm644 ../.github/shadps4.png $out/share/icons/hicolor/512x512/apps/net.shadps4.shadPS4.png
> +    install -Dm644 -t $out/share/applications ../dist/net.shadps4.shadPS4.desktop
> +    install -Dm644 -t $out/share/metainfo ../dist/net.shadps4.shadPS4.metainfo.xml

Why is this necessary? Seems less robust
