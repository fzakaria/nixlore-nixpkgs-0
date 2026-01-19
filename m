From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringboard: 0.13.2-unstable-2025-12-19 -> 0.14.0-unstable-2026-01-19
Date: Mon, 19 Jan 2026 13:45:27 +0000
Message-ID: <481629.rc2704838279@nixpkgs.nixlore.dev>
In-Reply-To: <481629.rc2704784304@nixpkgs.nixlore.dev>
References: <481629@nixpkgs.nixlore.dev> <481629.rc2704784304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481629#discussion_r2704838279
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringboard/package.nix b/pkgs/by-name/ri/ringboard/package.nix
> @@ -102,6 +102,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    meta = {
>      description = "Fast, efficient, and composable clipboard manager for Linux";
>      homepage = "https://github.com/SUPERCILEX/clipboard-history";
> +    changelog = "${finalAttrs.homepage}/releases/tag/${finalAttrs.version}";

> Why do you think hardcoding is better? I always learned "don't repeat yourself".

Both would work fine of course.
In nixpkgs, we sometimes avoid relying to much on extra links like this.
For instance, a few years ago, we moved away from using `pname` in `meta` attributes.
Having as much consistency as possible across the tree is generally a net positive too IMHO.
