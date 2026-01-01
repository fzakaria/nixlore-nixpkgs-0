From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.blis: 1.3.0 -> 1.3.3
Date: Thu, 01 Jan 2026 14:21:17 +0000
Message-ID: <475834.rc2656390295@nixpkgs.nixlore.dev>
In-Reply-To: <475834.patch.1fdbaec0bbb3@nixpkgs.nixlore.dev>
References: <475834@nixpkgs.nixlore.dev> <475834.patch.1fdbaec0bbb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475834#discussion_r2656390295
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blis/default.nix b/pkgs/development/python-modules/blis/default.nix
> @@ -45,9 +54,14 @@ buildPythonPackage rec {
>          # error: [Errno 2] No such file or directory: '/build/source/blis/_src/make/linux-cortexa57.jsonl'
>          (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64)
>  
> -        # clang: error: unknown argument '-mavx512pf'; did you mean '-mavx512f'?
> -        # Patching blis/_src/config/knl/make_defs.mk to remove the said flag does not work
> -        || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64)
> +        # cc1: error: bad value ‘knl’ for ‘-march=’ switch

Please open an upstream issue for this (if not already done)
