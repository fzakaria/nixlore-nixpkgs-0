From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-compute-runtime-legacy1: fix GCC 16 build
Date: Wed, 30 Sep 2026 23:59:05 +0000
Message-ID: <568713.rc4150454751@nixpkgs.nixlore.dev>
In-Reply-To: <568713.patch.22c050c199fe@nixpkgs.nixlore.dev>
References: <568713@nixpkgs.nixlore.dev> <568713.patch.22c050c199fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568713#discussion_r4150454751
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix b/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix
> @@ -43,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
>    patches = [
>      # https://github.com/intel/compute-runtime/pull/879
>      ./add-cstdint-include-gcc15.patch
> +    # https://github.com/intel/compute-runtime/commit/c1eb6c1a183c2f69e0d6e9ed5aa042fac2201217

can we use fetchpatch instead ?
