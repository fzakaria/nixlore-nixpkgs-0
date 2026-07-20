From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gnomeExtensions: bump 2026-07-19
Date: Mon, 20 Jul 2026 20:04:05 +0000
Message-ID: <543561.rc3617199643@nixpkgs.nixlore.dev>
In-Reply-To: <543561.rc3616798696@nixpkgs.nixlore.dev>
References: <543561@nixpkgs.nixlore.dev> <543561.rc3616798696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543561#discussion_r3617199643
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
> @@ -109,7 +109,6 @@ lib.trivial.pipe super [
>          xdg_utils = xdg-utils;
>          gtk3_gsettings_path = glib.getSchemaPath gtk3;
>          nautilus_gsettings_path = glib.getSchemaPath nautilus;
> -        typelib_path = "${gtk3}/lib/girepository-1.0";

I was able to open and change settings in a VM.
