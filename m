From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quantframe: 1.4.3 - 1.5.3
Date: Sun, 21 Sep 2025 10:10:48 +0000
Message-ID: <444782.rc2366159736@nixpkgs.nixlore.dev>
In-Reply-To: <444782.patch.ee53492cc6a4@nixpkgs.nixlore.dev>
References: <444782@nixpkgs.nixlore.dev> <444782.patch.ee53492cc6a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444782#discussion_r2366159736
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quantframe/package.nix b/pkgs/by-name/qu/quantframe/package.nix
> @@ -1,30 +1,15 @@
> [...]
> -  libayatana-appindicator,
> -  gtk3,
> -  nix-update-script,
> -}:
> -
> +{ lib, rustPlatform, fetchFromGitHub, cargo-tauri, nodejs, pnpm_9, pkg-config
> +, glib-networking, openssl, webkitgtk_4_1, wrapGAppsHook3, libsoup_3
> +, libayatana-appindicator, gtk3, nix-update-script, }:

you must use Nixfmt v1, not `nixfmt-classic`
