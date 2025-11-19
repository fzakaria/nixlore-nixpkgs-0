From: "ingenarel" <ingenarel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discordo: fix license
Date: Wed, 19 Nov 2025 09:12:55 +0000
Message-ID: <462958.rc2541162308@nixpkgs.nixlore.dev>
In-Reply-To: <462958.rc2540233328@nixpkgs.nixlore.dev>
References: <462958@nixpkgs.nixlore.dev> <462958.rc2540233328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462958#discussion_r2541162308
X-GitHub-Login: ingenarel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discordo/package.nix b/pkgs/by-name/di/discordo/package.nix
> @@ -50,7 +50,7 @@ buildGoModule (finalAttrs: {
>    meta = {
>      description = "Lightweight, secure, and feature-rich Discord terminal client";
>      homepage = "https://github.com/ayn2op/discordo";
> -    license = lib.licenses.mit;
> +    license = lib.licenses.gpl3Plus;

sorry but what do you mean by later versions?

if you're talking about discordo they don't release any releases/tags, at least for now

and if you're talking about the license then that's just what it is, at least that's what i think (i'm not a nix maintainer i'm maintain this package for gentoo's guru and i decided to notify the other distro maintainers when i noticed that the license change got unnoticed by any of us)
