From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winboat: Fix build by specifying dependency versions
Date: Wed, 25 Mar 2026 02:29:48 +0000
Message-ID: <503185.rc2985360863@nixpkgs.nixlore.dev>
In-Reply-To: <503185.patch.e3c7fb832554@nixpkgs.nixlore.dev>
References: <503185@nixpkgs.nixlore.dev> <503185.patch.e3c7fb832554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503185#discussion_r2985360863
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winboat/guest-server.nix b/pkgs/by-name/wi/winboat/guest-server.nix
> @@ -1,9 +1,12 @@
>  {
>    lib,
>    buildGoModule,
> +  pkgs,
>    winboat,
>  }:
> -buildGoModule {

use `buildGo125Module` directly
