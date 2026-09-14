From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: add web assembly engines
Date: Mon, 14 Sep 2026 08:21:36 +0000
Message-ID: <562695.rc4003372015@nixpkgs.nixlore.dev>
In-Reply-To: <562695.rc4002693561@nixpkgs.nixlore.dev>
References: <562695@nixpkgs.nixlore.dev> <562695.rc4002693561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562695#discussion_r4003372015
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

Okay.
