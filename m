From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: Fix passthru.updateScripts of NGI-maintained derivations
Date: Mon, 22 Sep 2025 12:22:14 +0000
Message-ID: <444745.rc2368066740@nixpkgs.nixlore.dev>
In-Reply-To: <444745.rc2367989490@nixpkgs.nixlore.dev>
References: <444745@nixpkgs.nixlore.dev> <444745.rc2367989490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444745#discussion_r2368066740
X-GitHub-Login: OPNA2608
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

You mean a file? Sure, can do.
