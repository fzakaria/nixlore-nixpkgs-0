From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gnomeExtensions: bump 2026-07-19
Date: Mon, 20 Jul 2026 14:54:23 +0000
Message-ID: <543561.rc3615224035@nixpkgs.nixlore.dev>
In-Reply-To: <543561.rc3613517327@nixpkgs.nixlore.dev>
References: <543561@nixpkgs.nixlore.dev> <543561.rc3613517327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543561#discussion_r3615224035
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/pidgin-im-integration/default.nix b/pkgs/desktops/gnome/extensions/pidgin-im-integration/default.nix
> @@ -42,4 +41,4 @@ stdenv.mkDerivation rec {
>      maintainers = [ ];
>      broken = lib.versionAtLeast gnome-shell.version "3.32"; # Doesn't support 3.34

Just tried to test it, but this is also missing a hash update. 👀

And with the update, it doesn't build out of the box, unfortunately.
