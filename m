From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odamex: move icons from not spec-compliant location
Date: Wed, 04 Mar 2026 08:02:30 +0000
Message-ID: <496421.rc2882366685@nixpkgs.nixlore.dev>
In-Reply-To: <496421.rc2882335209@nixpkgs.nixlore.dev>
References: <496421@nixpkgs.nixlore.dev> <496421.rc2882335209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496421#discussion_r2882366685
X-GitHub-Login: pancaek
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

oh 🤦 I see why. If you look at the hicolor section next to what I removed, it's missing the apps folder part of it, apparently my eyes glazed over it cause it was almost right

I'll fix it tomorrow!
