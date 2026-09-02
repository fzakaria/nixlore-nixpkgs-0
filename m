From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] jetbrains.*: expose libdbm, general cleanups
Date: Wed, 02 Sep 2026 20:33:43 +0000
Message-ID: <553326.rc3918392497@nixpkgs.nixlore.dev>
In-Reply-To: <553326.patch.d31d4cc946cc@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev> <553326.patch.d31d4cc946cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326#discussion_r3918392497
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetbrains-libdbm/libdbusmenu.nix b/pkgs/by-name/je/jetbrains-libdbm/libdbusmenu.nix
> @@ -0,0 +1,96 @@
> [...]
> +  pkg-config,
> +  stdenv,
> +  vala,
> +}:
> +# This is directly based on ../../li/libdbusmenu .
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "libdbusmenu-glib";
> +  version = "jetbrains-fork";

This is not a regression, but strictly speaking all package versions should start with a number. Typically, this means `0-unstable-DATE`; I suppose here `0-jetbrains-fork-DATE` could make sense? (Assuming 0 is appropriate; it'd be better to start the version with the actual version jetbrains forked from).

Not a regression, so not blocking. But would be nice to fix.
