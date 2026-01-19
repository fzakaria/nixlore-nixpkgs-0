From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringboard: 0.13.2-unstable-2025-12-19 -> 0.14.0-unstable-2026-01-19
Date: Mon, 19 Jan 2026 13:55:20 +0000
Message-ID: <481629.rc2704872805@nixpkgs.nixlore.dev>
In-Reply-To: <481629.rc2704784304@nixpkgs.nixlore.dev>
References: <481629@nixpkgs.nixlore.dev> <481629.rc2704784304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481629#discussion_r2704872805
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringboard/package.nix b/pkgs/by-name/ri/ringboard/package.nix
> @@ -102,6 +102,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    meta = {
>      description = "Fast, efficient, and composable clipboard manager for Linux";
>      homepage = "https://github.com/SUPERCILEX/clipboard-history";
> +    changelog = "${finalAttrs.homepage}/releases/tag/${finalAttrs.version}";

> For instance, a few years ago, we moved away from using pname in meta attributes.

I've noticed this trend in nixpkgs, but I never understood why.
I still don't.

Of course I'll change the code as suggested anyway!
