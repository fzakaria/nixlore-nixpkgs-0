From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lx-music-desktop: fix build by pinning nodejs to 22
Date: Thu, 01 Jan 2026 10:10:31 +0000
Message-ID: <475847.rc2656240106@nixpkgs.nixlore.dev>
In-Reply-To: <475847.patch.efa71591dbcb@nixpkgs.nixlore.dev>
References: <475847@nixpkgs.nixlore.dev> <475847.patch.efa71591dbcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475847#discussion_r2656240106
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lx/lx-music-desktop/package.nix b/pkgs/by-name/lx/lx-music-desktop/package.nix
> @@ -63,6 +64,8 @@ buildNpmPackage rec {
>      copyDesktopItems
>    ];
>  
> +  nodejs = nodejs_22;

Please add a comment here
