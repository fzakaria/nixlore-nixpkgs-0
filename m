From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gnomeExtensions: bump 2026-07-19
Date: Mon, 20 Jul 2026 18:57:18 +0000
Message-ID: <543561.rc3616798696@nixpkgs.nixlore.dev>
In-Reply-To: <543561.patch.b74cf98da8e7@nixpkgs.nixlore.dev>
References: <543561@nixpkgs.nixlore.dev> <543561.patch.b74cf98da8e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543561#discussion_r3616798696
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
> @@ -109,7 +109,6 @@ lib.trivial.pipe super [
>          xdg_utils = xdg-utils;
>          gtk3_gsettings_path = glib.getSchemaPath gtk3;
>          nautilus_gsettings_path = glib.getSchemaPath nautilus;
> -        typelib_path = "${gtk3}/lib/girepository-1.0";

Do preferences work without this? Though it is likely not needed thanks to https://gitlab.com/rastersoft/desktop-icons-ng/-/commit/aa27c4a5170a6f738f23c20c0496fb459c1be0c4
