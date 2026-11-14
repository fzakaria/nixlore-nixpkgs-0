From: "1dragon-xyz" <1dragon-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomodorange: init at 0.1.2
Date: Sat, 14 Nov 2026 09:08:42 +0000
Message-ID: <519743.rc4572731631@nixpkgs.nixlore.dev>
In-Reply-To: <519743.rc3507599291@nixpkgs.nixlore.dev>
References: <519743@nixpkgs.nixlore.dev> <519743.rc3507599291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519743#discussion_r4572731631
X-GitHub-Login: 1dragon-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomodorange/package.nix b/pkgs/by-name/to/tomodorange/package.nix
> @@ -0,0 +1,26 @@
> +{ lib, rustPlatform, fetchFromGitHub, pkg-config, wayland, libcosmic }:

@FliegendeWurst Thanks for the review! Switched to `libcosmicAppHook` with the required dependencies (`alsa-lib`, `dbus`, `expat`, `fontconfig`, `freetype`), enabled `__structuredAttrs = true;`, updated to `0.1.2`, added `postInstall` for the desktop entry/icon/metainfo, and replaced the placeholder hashes with verified hashes built via `nix-build` against `nixos-unstable`. All CI checks are now passing.
