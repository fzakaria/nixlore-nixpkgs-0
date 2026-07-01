From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seamonkey: init at 2.53.23
Date: Wed, 01 Jul 2026 12:52:37 +0000
Message-ID: <510712.rc3506029564@nixpkgs.nixlore.dev>
In-Reply-To: <510712.patch.a3ae4b6100ad@nixpkgs.nixlore.dev>
References: <510712@nixpkgs.nixlore.dev> <510712.patch.a3ae4b6100ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510712#discussion_r3506029564
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seamonkey/package.nix b/pkgs/by-name/se/seamonkey/package.nix
> @@ -0,0 +1,55 @@
> +{ lib, stdenv, fetchurl, gtk3, gtk2, gdk-pixbuf, dbus-glib, xorg, libpulseaudio, libGL, pango, freetype, fontconfig, autoPatchelfHook, makeWrapper, wrapGAppsHook3}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "seamonkey";
> +  version = "2.53.23";
> +
> +  src = fetchurl {

There should be a comment explaining why we do not build the package from source. (Too complicated? https://www.seamonkey-project.org/dev/code-development)
