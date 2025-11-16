From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [25.05] podman-desktop: 1.19.1 -> 1.22.1; bump to electron_38
Date: Sun, 16 Nov 2025 22:01:11 +0000
Message-ID: <462053.rc2532270323@nixpkgs.nixlore.dev>
In-Reply-To: <462053.rc2531483959@nixpkgs.nixlore.dev>
References: <462053@nixpkgs.nixlore.dev> <462053.rc2531483959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462053#discussion_r2532270323
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
> @@ -148,7 +161,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [
>        booxter
> -      panda2134

Because the maintainer is not responsive. (It's a backport and I included it while going through the list of patches to the package to backport - since we have to do the backport for security reasons anyway.)
