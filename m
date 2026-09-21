From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wamr: build shared libraries instead of static ones
Date: Mon, 21 Sep 2026 23:01:42 +0000
Message-ID: <565059.rc4067121909@nixpkgs.nixlore.dev>
In-Reply-To: <565059.rc4066525652@nixpkgs.nixlore.dev>
References: <565059@nixpkgs.nixlore.dev> <565059.rc4066525652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565059#discussion_r4067121909
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wamr/package.nix b/pkgs/by-name/wa/wamr/package.nix
> @@ -20,6 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    cmakeFlags = [
>      "-DWAMR_BUILD_SIMD=0"
> +    "-DBUILD_SHARED_LIBS=ON"

Thx!
