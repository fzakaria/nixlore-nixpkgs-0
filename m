From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 5.040 -> 5.044
Date: Fri, 30 Jan 2026 10:54:02 +0000
Message-ID: <482634.rc2745703808@nixpkgs.nixlore.dev>
In-Reply-To: <482634.rc2743723536@nixpkgs.nixlore.dev>
References: <482634@nixpkgs.nixlore.dev> <482634.rc2743723536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482634#discussion_r2745703808
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verilator/package.nix b/pkgs/by-name/ve/verilator/package.nix
> @@ -1,26 +1,25 @@
> [...]
>    numactl,
> -  coreutils,
> -  gdb,
> +  perl,
> +  python3,
> +  stdenv,
> +  systemc,
> +  which,

Done.
