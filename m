From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r2modman: 3.2.18 -> 3.2.20
Date: Wed, 21 Oct 2026 18:17:15 +0000
Message-ID: <556060.rc4340354726@nixpkgs.nixlore.dev>
In-Reply-To: <556060.patch.818245e4e77a@nixpkgs.nixlore.dev>
References: <556060@nixpkgs.nixlore.dev> <556060.patch.818245e4e77a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556060#discussion_r4340354726
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/r2/r2modman/package.nix b/pkgs/by-name/r2/r2modman/package.nix
> @@ -126,8 +116,6 @@ stdenv.mkDerivation (finalAttrs: {
>      })
>    ];
>  
> -  passthru.updateScript = ./update.sh;

Should this be replaced with `nix-update-script`?
