From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winetricks: apply patch to make WINE_BIN and WINESERVER_BIN overridable
Date: Sun, 11 Oct 2026 00:06:06 +0000
Message-ID: <431117.rc4239666868@nixpkgs.nixlore.dev>
In-Reply-To: <431117.patch.840d0b1fb353@nixpkgs.nixlore.dev>
References: <431117@nixpkgs.nixlore.dev> <431117.patch.840d0b1fb353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431117#discussion_r4239666868
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/winetricks.nix b/pkgs/applications/emulators/wine/winetricks.nix
> @@ -21,6 +22,15 @@ stdenv.mkDerivation rec {
>  
>    src = (callPackage ./sources.nix { }).winetricks;
>  
> +  patches = [
> +    (fetchpatch {

This is already included with https://github.com/NixOS/nixpkgs/pull/484159
