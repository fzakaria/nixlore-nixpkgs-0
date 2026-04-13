From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-away: use buildGo125Module
Date: Mon, 13 Apr 2026 19:56:45 +0000
Message-ID: <509695.rc3075466126@nixpkgs.nixlore.dev>
In-Reply-To: <509695.patch.4b065c03d865@nixpkgs.nixlore.dev>
References: <509695@nixpkgs.nixlore.dev> <509695.patch.4b065c03d865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509695#discussion_r3075466126
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-away/package.nix b/pkgs/by-name/go/go-away/package.nix
> @@ -1,6 +1,6 @@
>  {
>    lib,
> -  buildGoModule,
> +  buildGo125Module,

Please add a comment why this need to be pinned and under which condition the pin can be removed. See 2.) in https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/README.md#go-toolchainbuilder-upgrade-policy
