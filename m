From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.63.2 -> 0.64.0
Date: Sun, 13 Sep 2026 22:52:02 +0000
Message-ID: <562748.rc4001157211@nixpkgs.nixlore.dev>
In-Reply-To: <562748.patch.9f75d06f97ba@nixpkgs.nixlore.dev>
References: <562748@nixpkgs.nixlore.dev> <562748.patch.9f75d06f97ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562748#discussion_r4001157211
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
> @@ -19,18 +18,18 @@
>    plugins ? [ ],
>  }:
>  
> -buildGoModule (finalAttrs: {
> +buildGoLatestModule (finalAttrs: {

use of `buildGoLatestModule` is discouraged, as we want to avoid mass rebuilds when bumping `buildGoLatestModule`. Consider `buildGo127Module`
