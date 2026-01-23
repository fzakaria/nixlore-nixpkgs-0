From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-vlsi: fix build failure with -D_FORTIFY_SOURCE
Date: Fri, 23 Jan 2026 15:35:57 +0000
Message-ID: <483019.rc2721727702@nixpkgs.nixlore.dev>
In-Reply-To: <483019.rc2720734017@nixpkgs.nixlore.dev>
References: <483019@nixpkgs.nixlore.dev> <483019.rc2720734017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483019#discussion_r2721727702
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magic-vlsi/package.nix b/pkgs/by-name/ma/magic-vlsi/package.nix
> @@ -1,19 +1,20 @@
> [...]
>    mesa_glu,
>    ncurses,
> +  python3,
>    tcl,
>    tcsh,
>    tk,
> -  fixDarwinDylibNames,
>  }:

Ok. Done.
