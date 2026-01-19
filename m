From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringboard: 0.13.2-unstable-2025-12-19 -> 0.14.0-unstable-2026-01-19
Date: Mon, 19 Jan 2026 13:48:40 +0000
Message-ID: <481629.rc2704849592@nixpkgs.nixlore.dev>
In-Reply-To: <481629.rc2704803110@nixpkgs.nixlore.dev>
References: <481629@nixpkgs.nixlore.dev> <481629.rc2704803110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481629#discussion_r2704849592
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringboard/package.nix b/pkgs/by-name/ri/ringboard/package.nix
> @@ -19,19 +19,19 @@ assert lib.assertOneOf "displayServer" displayServer [
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "ringboard" + lib.optionalString (displayServer == "wayland") "-wayland";
> -
> +

What does Gnome have to do with it?
This package works with any desktop or window manager.

How does the updateScript work and how do I test it?
