From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {crystal_1_14,crystal_1_15,crystal_1_16,crystal_1_17}: bump LLVM; crystal_1_11: drop
Date: Thu, 04 Sep 2025 13:03:42 +0000
Message-ID: <439928.rc2322066991@nixpkgs.nixlore.dev>
In-Reply-To: <439928.rc2321990856@nixpkgs.nixlore.dev>
References: <439928@nixpkgs.nixlore.dev> <439928.rc2321990856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439928#discussion_r2322066991
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -168,11 +169,6 @@ let
>          export threads=$NIX_BUILD_CORES
>          export CRYSTAL_CACHE_DIR=$TMP
>          export MACOSX_DEPLOYMENT_TARGET=10.11
> -
> -        # Available since 1.13.0 https://github.com/crystal-lang/crystal/pull/14574
> -        if [[ -f src/SOURCE_DATE_EPOCH ]]; then
> -          export SOURCE_DATE_EPOCH="$(<src/SOURCE_DATE_EPOCH)"
> -        fi

Good catch, thank you! Fixed.
