From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_osm-gps-map:_patch_libsoup_2.4_=E2=86=92_3.0?=
Date: Fri, 01 Aug 2025 09:48:26 +0000
Message-ID: <429473.rc2247495439@nixpkgs.nixlore.dev>
In-Reply-To: <429473.rc2243084784@nixpkgs.nixlore.dev>
References: <429473@nixpkgs.nixlore.dev> <429473.rc2243084784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429473#discussion_r2247495439
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osm-gps-map/package.nix b/pkgs/by-name/os/osm-gps-map/package.nix
> @@ -21,6 +22,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # 1. 0001-Drop-support-for-libsoup-older-than-2.42.patch
> +    (fetchpatch2 {
> +      url = "https://salsa.debian.org/debian-gis-team/osm-gps-map/-/raw/debian/1.2.0-4/debian/patches/0001-Drop-support-for-libsoup-older-than-2.42.patch";
> +      hash = "sha256-9KSqXV1ZO21nERlhp0/nZkMuGuMpsr1RfszKkTjyvSo=";
> +    })
> +    # 2. port-to-libsoup3.patch
> +    (fetchpatch2 {
> +      url = "https://salsa.debian.org/debian-gis-team/osm-gps-map/-/raw/debian/1.2.0-4/debian/patches/0001-Port-to-libsoup3.patch";

@Mic92 do you have any advice or recommendations that I/we should look at before resolving? If there's a better way to do this, please do let me know :pray:
