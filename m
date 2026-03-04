From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odamex: move icons from not spec-compliant location
Date: Wed, 04 Mar 2026 08:27:29 +0000
Message-ID: <496421.rc2882461773@nixpkgs.nixlore.dev>
In-Reply-To: <496421.rc2882335209@nixpkgs.nixlore.dev>
References: <496421@nixpkgs.nixlore.dev> <496421.rc2882335209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496421#discussion_r2882461773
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

That's totally understandable, I also missed it.
