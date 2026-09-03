From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] jetbrains.*: expose libdbm, general cleanups
Date: Thu, 03 Sep 2026 15:37:14 +0000
Message-ID: <553326.rc3926113490@nixpkgs.nixlore.dev>
In-Reply-To: <553326.rc3925953802@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev> <553326.rc3925953802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326#discussion_r3926113490
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetbrains-libdbm/package.nix b/pkgs/by-name/je/jetbrains-libdbm/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  lib,
> +  libx11,
> +  pkg-config,
> +  stdenv,
> +}:
> +let
> +  libdbusmenu-jb = callPackage ./libdbusmenu.nix { };
> +in

I kinda don't want this to become part of the "interface" of that package by even allowing that, there's no point anyway.
