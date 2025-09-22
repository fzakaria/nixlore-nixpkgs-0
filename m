From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: Fix passthru.updateScripts of NGI-maintained derivations
Date: Mon, 22 Sep 2025 12:06:00 +0000
Message-ID: <444745.rc2367989490@nixpkgs.nixlore.dev>
In-Reply-To: <444745.patch.a7ea0abc1b14@nixpkgs.nixlore.dev>
References: <444745@nixpkgs.nixlore.dev> <444745.patch.a7ea0abc1b14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444745#discussion_r2367989490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autobase/package.nix b/pkgs/by-name/au/autobase/package.nix
> @@ -27,7 +33,60 @@ buildNpmPackage (finalAttrs: {
> [...]
> +      name = "update-autobase-lockfile-npmDepsHash";
> +      runtimeInputs = [
> +        nix
> +        nodejs
> +        prefetch-npm-deps
> +        sd
> +      ];
> +      text = ''

Those long scripts should probably be in an extra update script
