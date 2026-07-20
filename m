From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gnomeExtensions: bump 2026-07-19
Date: Mon, 20 Jul 2026 10:15:20 +0000
Message-ID: <543561.rc3613517327@nixpkgs.nixlore.dev>
In-Reply-To: <543561.patch.4e626fe7e5fb@nixpkgs.nixlore.dev>
References: <543561@nixpkgs.nixlore.dev> <543561.patch.4e626fe7e5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543561#discussion_r3613517327
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/pidgin-im-integration/default.nix b/pkgs/desktops/gnome/extensions/pidgin-im-integration/default.nix
> @@ -42,4 +41,4 @@ stdenv.mkDerivation rec {
>      maintainers = [ ];
>      broken = lib.versionAtLeast gnome-shell.version "3.32"; # Doesn't support 3.34

This extension is still marked as broken. Have you verified that it builds? OTOH [`shell-version`](https://github.com/muffinmad/pidgin-im-gnome-shell-extension/blob/v48/metadata.json#L8) also only lists GNOME 45 as supported, so we may want to consider dropping the manual packaging.
