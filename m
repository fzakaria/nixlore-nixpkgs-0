From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] various: move qt6 applications to by-name (easy cases)
Date: Fri, 23 Jan 2026 16:01:00 +0000
Message-ID: <476463.rc2721827544@nixpkgs.nixlore.dev>
In-Reply-To: <476463.rc2718941130@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev> <476463.rc2718941130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463#discussion_r2721827544
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/input-leap/package.nix b/pkgs/by-name/in/input-leap/package.nix
> @@ -21,20 +21,20 @@
> [...]
>    wrapGAppsHook3,
> -  wrapQtAppsHook,
>  }:
> -
> -stdenv.mkDerivation rec {
> +let
> +  avahi' = avahi.override { withLibdnssdCompat = true; };
> +in

done
