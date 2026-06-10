From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.5.0 -> 18.12.0
Date: Wed, 10 Jun 2026 15:56:28 +0000
Message-ID: <527809.rc3389703726@nixpkgs.nixlore.dev>
In-Reply-To: <527809.rc3388948622@nixpkgs.nixlore.dev>
References: <527809@nixpkgs.nixlore.dev> <527809.rc3388948622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527809#discussion_r3389703726
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
> @@ -121,44 +152,54 @@ buildNpmPackage rec {
> [...]
> -  # copied from deb file
> +  # matches upstream electron-builder.yaml linux.desktop config
>    desktopItems = [
>      (makeDesktopItem {
> -      name = "super-productivity";
> -      desktopName = "superProductivity";
> -      exec = "super-productivity %u";
> +      name = "superproductivity";

I think the symlink is unnecessary, but I think it should go in the changelog.
