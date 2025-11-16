From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [25.05] podman-desktop: 1.19.1 -> 1.22.1; bump to electron_38
Date: Sun, 16 Nov 2025 06:40:15 +0000
Message-ID: <462053.rc2531483959@nixpkgs.nixlore.dev>
In-Reply-To: <462053.patch.37d147298476@nixpkgs.nixlore.dev>
References: <462053@nixpkgs.nixlore.dev> <462053.patch.37d147298476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462053#discussion_r2531483959
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
> @@ -148,7 +161,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [
>        booxter
> -      panda2134

Why removing this maintainer ?
