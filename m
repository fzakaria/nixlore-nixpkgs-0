From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dvdisaster: 0.79.10 -> 0.79.10-pl5, modernization, added myself as maintainer
Date: Thu, 21 Aug 2025 21:03:27 +0000
Message-ID: <435662.rc2292129397@nixpkgs.nixlore.dev>
In-Reply-To: <435662.patch.dbb6eaff8680@nixpkgs.nixlore.dev>
References: <435662@nixpkgs.nixlore.dev> <435662.patch.dbb6eaff8680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435662#discussion_r2292129397
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dv/dvdisaster/package.nix b/pkgs/by-name/dv/dvdisaster/package.nix
> @@ -1,46 +1,43 @@
> [...]
>      glib
> -    gtk2
> -  ];
> -
> -  patches = lib.optionals enableSoftening [
> -    ./encryption.patch
> -    ./dvdrom.patch
> -    ./gcc14-fix.patch

Note: GCC 14 fix is not needed anymore, and the encryption and DVD-ROM patches are now part of the source code
