From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide: use copyDesktopItems for desktop entry installation
Date: Fri, 13 Nov 2026 22:53:11 +0000
Message-ID: <565437.rc4569584616@nixpkgs.nixlore.dev>
In-Reply-To: <565437.patch.c382249b9306@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev> <565437.patch.c382249b9306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437#discussion_r4569584616
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jameica/package.nix b/pkgs/by-name/ja/jameica/package.nix
> @@ -87,7 +92,6 @@ stdenv.mkDerivation rec {
>      install -Dm644 releases/${version}/jameica/jameica.jar $out/share/java/
>      install -Dm644 plugin.xml $out/share/java/
>      install -Dm644 build/jameica-icon.png $out/share/icons/hicolor/64x64/apps/jameica.png
> -    cp ${desktopItem}/share/applications/* $out/share/applications/

There is unnecessary `mkdir -p $out/share/applications` in this package too, please remove
