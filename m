From: "smissingham" <smissingham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-desktop: refactor
Date: Tue, 10 Mar 2026 15:11:48 +0000
Message-ID: <483392.rc2912482422@nixpkgs.nixlore.dev>
In-Reply-To: <483392.rc2870391605@nixpkgs.nixlore.dev>
References: <483392@nixpkgs.nixlore.dev> <483392.rc2870391605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483392#discussion_r2912482422
X-GitHub-Login: smissingham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filen-desktop/package.nix b/pkgs/by-name/fi/filen-desktop/package.nix
> @@ -66,36 +64,85 @@ buildNpmPackage {
> [...]
>  
> -  # Create binary wrapper and desktopItem
> -  # desktopItem auto-creates the .app bundle for Darwin
> -  postInstall = ''
> -    makeWrapper ${pkgs.electron}/bin/electron $out/bin/${packageName} \
> -      --set-default ELECTRON_IS_DEV 0 \
> -      --add-flags $out/lib/node_modules/@filen/desktop/dist/index.js \
> -      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ pkgs.stdenv.cc.cc.lib ]}"

Restored
