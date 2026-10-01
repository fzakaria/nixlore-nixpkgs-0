From: "CoffeeImpliesCode" <CoffeeImpliesCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-compute-runtime-legacy1: fix GCC 16 build
Date: Thu, 01 Oct 2026 13:19:47 +0000
Message-ID: <568713.rc4155802988@nixpkgs.nixlore.dev>
In-Reply-To: <568713.rc4150454751@nixpkgs.nixlore.dev>
References: <568713@nixpkgs.nixlore.dev> <568713.rc4150454751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568713#discussion_r4155802988
X-GitHub-Login: CoffeeImpliesCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix b/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix
> @@ -43,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
>    patches = [
>      # https://github.com/intel/compute-runtime/pull/879
>      ./add-cstdint-include-gcc15.patch
> +    # https://github.com/intel/compute-runtime/commit/c1eb6c1a183c2f69e0d6e9ed5aa042fac2201217

sure, changed it, is that version fine?
