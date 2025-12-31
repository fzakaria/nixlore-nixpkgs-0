From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinact: sync go patch version
Date: Wed, 31 Dec 2025 01:32:10 +0000
Message-ID: <472064.rc2654544576@nixpkgs.nixlore.dev>
In-Reply-To: <472064.patch.6c3d094fd1b3@nixpkgs.nixlore.dev>
References: <472064@nixpkgs.nixlore.dev> <472064.patch.6c3d094fd1b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472064#discussion_r2654544576
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinact/package.nix b/pkgs/by-name/pi/pinact/package.nix
> @@ -13,16 +14,26 @@ let
>  in
>  buildGoModule (finalAttrs: {
>    pname = "pinact";
> -  version = "3.4.5";
> +  version = "3.6.0";

This version update is outdated because PR #475447 was merged. However, we still need the Go version sync for future updates.
