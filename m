From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] x{init,input,wd,kbcomp}: migrate to pkgs/by-name && xorg.{libXtrap,xtrap}: drop
Date: Sat, 10 Jan 2026 00:15:12 +0000
Message-ID: <470439.rc2677993150@nixpkgs.nixlore.dev>
In-Reply-To: <470439.patch.e896fd011f1d@nixpkgs.nixlore.dev>
References: <470439@nixpkgs.nixlore.dev> <470439.patch.e896fd011f1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470439#discussion_r2677993150
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -2210,8 +2176,6 @@ self: with self; {
>        stdenv,
>        pkg-config,
>        fetchurl,
> -      libX11,
> -      libxkbfile,

Unrelated changes in this commit
