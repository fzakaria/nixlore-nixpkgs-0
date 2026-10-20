From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.v4l2loopback: fix modules.devname conflict
Date: Tue, 20 Oct 2026 20:58:07 +0000
Message-ID: <575861.rc4330234404@nixpkgs.nixlore.dev>
In-Reply-To: <575861.patch.40df9d166b82@nixpkgs.nixlore.dev>
References: <575861@nixpkgs.nixlore.dev> <575861.patch.40df9d166b82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575861#discussion_r4330234404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/v4l2loopback/default.nix b/pkgs/os-specific/linux/v4l2loopback/default.nix
> @@ -25,7 +25,6 @@ stdenv.mkDerivation rec {
>    ];
>  
>    preBuild = ''
> -    substituteInPlace Makefile --replace-fail "modules_install" "INSTALL_MOD_PATH=$out modules_install"
>      sed -i '/depmod/d' Makefile

That is stale, right?
