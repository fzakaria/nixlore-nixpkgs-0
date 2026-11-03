From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud{34,35}Packages.apps.memories: init at 11.0.2
Date: Tue, 03 Nov 2026 15:46:16 +0000
Message-ID: <582597.rc4456988767@nixpkgs.nixlore.dev>
In-Reply-To: <582597.patch.8f0ca87428c1@nixpkgs.nixlore.dev>
References: <582597@nixpkgs.nixlore.dev> <582597.patch.8f0ca87428c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582597#discussion_r4456988767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/memories.nix b/pkgs/servers/nextcloud/packages/apps/memories.nix
> @@ -35,9 +43,9 @@ let
>      maintainers = with lib.maintainers; [ SuperSandro2000 ];
>    };
>  
> -  go-vod = buildGoModule rec {
> +  go-vod = buildGoLatestModule rec {

Please use buildGo127Module to not auto update to 1.28 when it is available
