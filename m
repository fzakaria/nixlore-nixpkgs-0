From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odamex: move icons from not spec-compliant location
Date: Wed, 04 Mar 2026 07:53:13 +0000
Message-ID: <496421.rc2882335209@nixpkgs.nixlore.dev>
In-Reply-To: <496421.patch.5ca0a4371a02@nixpkgs.nixlore.dev>
References: <496421@nixpkgs.nixlore.dev> <496421.patch.5ca0a4371a02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496421#discussion_r2882335209
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odamex/package.nix b/pkgs/by-name/od/odamex/package.nix
> @@ -133,9 +133,6 @@ stdenv.mkDerivation (finalAttrs: {
>                install -Dm644 ../media/icon_"$name"_"$size".png \
>                  $out/share/icons/hicolor/"$size"x"$size"/"$name".png
>              done
> -
> -            install -Dm644 ../media/icon_"$name"_128.png \
> -              $out/share/pixmaps/"$name".png

Removing this breaks the desktop icons for me on Gnome 49, `x86_64-linux`:

https://github.com/user-attachments/assets/40792fee-7ecb-4220-a10c-bfab16df7fc2

Previously with `pixmaps`

https://github.com/user-attachments/assets/5cdcc756-bcee-4e84-bea7-8a8e215e627c
