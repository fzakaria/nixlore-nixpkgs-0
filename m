From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 5.040 -> 5.044
Date: Thu, 29 Jan 2026 21:56:37 +0000
Message-ID: <482634.rc2743723536@nixpkgs.nixlore.dev>
In-Reply-To: <482634.patch.8f56e3ccb2a0@nixpkgs.nixlore.dev>
References: <482634@nixpkgs.nixlore.dev> <482634.patch.8f56e3ccb2a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482634#discussion_r2743723536
X-GitHub-Login: GaetanLepage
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

Please, leave the inputs sorted by order of apparition. Thanks.
