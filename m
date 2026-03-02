From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages: 7.1.1 -> 7.2.0
Date: Mon, 02 Mar 2026 08:33:12 +0000
Message-ID: <484792.rc2871143593@nixpkgs.nixlore.dev>
In-Reply-To: <484792.patch.3bc0e6a4c5fc@nixpkgs.nixlore.dev>
References: <484792@nixpkgs.nixlore.dev> <484792.patch.3bc0e6a4c5fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484792#discussion_r2871143593
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/rocm-comgr/default.nix b/pkgs/development/rocm-modules/rocm-comgr/default.nix
> @@ -30,20 +30,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        relative = "amd/comgr";
>      })
> -    #[Comgr] Extend ISA compatibility for CCOB
> +    # [Comgr] Extend ISA compatibility for CCOB
>      (fetchpatch {
> -      sha256 = "sha256-PCi0QHLiEQCTIYRtSSbhOjXANJ3zC3VLdMED1BEfQeg=";
> -      url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/fa80abb77d5ae6f8d89ab956e7ebda9c802a804f.patch";
> +      sha256 = "sha256-/50I+PqxL3oaQMqg5vR7+ibUcXO1SvfXBdw/sybRt1o=";

`sha256` -> `hash` (not that important)
