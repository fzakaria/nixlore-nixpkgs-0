From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: 10.9 -> 10.10
Date: Thu, 03 Dec 2026 14:30:58 +0000
Message-ID: <597062.rc4786214288@nixpkgs.nixlore.dev>
In-Reply-To: <597062.rc4786161897@nixpkgs.nixlore.dev>
References: <597062@nixpkgs.nixlore.dev> <597062.rc4786161897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597062#discussion_r4786214288
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sage/sage-tests.nix b/pkgs/by-name/sa/sage/sage-tests.nix
> @@ -67,6 +69,6 @@ stdenv.mkDerivation {
>      export GLIBC_TUNABLES=glibc.malloc.arena_max=4
>  
>      echo "Running sage tests with arguments ${timeSpecifier} ${patienceSpecifier} ${testArgs}"
> -    "sage" -t --timeout=0 --nthreads "$NIX_BUILD_CORES" --optional=sage ${timeSpecifier} ${patienceSpecifier} ${testArgs}
> +    "sage" -t --timeout=0 --nthreads "$NIX_BUILD_CORES" --random-seed 5 --optional=sage ${timeSpecifier} ${patienceSpecifier} ${testArgs}

If you do disable the test, please link to https://github.com/sagemath/sage/issues/40784. Thanks!
