From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove Mesa dependencies
Date: Mon, 11 May 2026 12:49:46 +0000
Message-ID: <518611.rc3218999546@nixpkgs.nixlore.dev>
In-Reply-To: <518611.rc3215467352@nixpkgs.nixlore.dev>
References: <518611@nixpkgs.nixlore.dev> <518611.rc3215467352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518611#discussion_r3218999546
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
> @@ -179,7 +178,6 @@ let
>        pkgs.libxi
>        pkgs.libxkbcommon
>        pkgs.libxslt
> -      pkgs.mesa
>        pkgs.mesa-demos

> It may be calling `glxinfo` or something.

Exactly that.
