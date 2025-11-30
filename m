From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aliases: use ` consistently, cleanup comments, use warnAlias
Date: Sun, 30 Nov 2025 02:44:49 +0000
Message-ID: <466458.rc2573308146@nixpkgs.nixlore.dev>
In-Reply-To: <466458.patch.6127ebd55c9a@nixpkgs.nixlore.dev>
References: <466458@nixpkgs.nixlore.dev> <466458.patch.6127ebd55c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466458#discussion_r2573308146
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -246,88 +246,87 @@ mapAliases {
> [...]
>    fuse2fs = if stdenv.hostPlatform.isLinux then e2fsprogs.fuse2fs else null; # Added 2022-03-27 preserve, reason: convenience, arch has a package named fuse2fs too.
>    uclibc = uclibc-ng; # preserve, because uclibc-ng can't be used in config string
> -  wlroots = wlroots_0_19; # preserve, reason: wlroots is unstable, we must keep depending on 'wlroots_0_*', convert to package after a stable(1.x) release
> +  wlroots = wlroots_0_19; # preserve, reason: wlroots is unstable, we must keep depending on `wlroots_0_*`, convert to package after a stable(1.x) release
>    wormhole-rs = magic-wormhole-rs; # Added 2022-05-30. preserve, reason: Arch package name, main binary name
>  
>    # keep-sorted start case=no numeric=yes block=yes
> -

diff -1 line is because of that
