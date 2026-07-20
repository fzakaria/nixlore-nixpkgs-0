From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gnomeExtensions: bump 2026-07-19
Date: Mon, 20 Jul 2026 14:14:56 +0000
Message-ID: <543561.rc3614939163@nixpkgs.nixlore.dev>
In-Reply-To: <543561.rc3613517327@nixpkgs.nixlore.dev>
References: <543561@nixpkgs.nixlore.dev> <543561.rc3613517327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543561#discussion_r3614939163
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/pidgin-im-integration/default.nix b/pkgs/desktops/gnome/extensions/pidgin-im-integration/default.nix
> @@ -42,4 +41,4 @@ stdenv.mkDerivation rec {
>      maintainers = [ ];
>      broken = lib.versionAtLeast gnome-shell.version "3.32"; # Doesn't support 3.34

it does build with NIXPKGS_ALLOW_BROKEN, but I haven't tested it; I'd be happy to remove it as well.
