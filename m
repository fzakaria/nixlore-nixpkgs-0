From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages: 7.1.1 -> 7.2.0
Date: Mon, 02 Mar 2026 08:28:02 +0000
Message-ID: <484792.rc2871125444@nixpkgs.nixlore.dev>
In-Reply-To: <484792.patch.3bc0e6a4c5fc@nixpkgs.nixlore.dev>
References: <484792@nixpkgs.nixlore.dev> <484792.patch.3bc0e6a4c5fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484792#discussion_r2871125444
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/clr/default.nix b/pkgs/development/rocm-modules/clr/default.nix
> @@ -148,8 +148,8 @@ stdenv.mkDerivation (finalAttrs: {
>      ./cmake-find-x11-libgl.patch
>      (fetchpatch {
>        # [PATCH] rocclr: Extend HIP ISA compatibility checks
> -      sha256 = "sha256-InUSIFI1MgkfocBEoZjO2BCgXNyfF10ehh9jkTtAPXs=";
> -      url = "https://github.com/GZGavinZhao/rocm-systems/commit/937dcfdd316b589509c061809186fe5451d22431.patch";
> +      sha256 = "sha256-3MsDL+OQg24wH1RDhbao74RuIbzEAmduwla9KOPzQ/M=";

can `fetchpatch` use `hash`?
Not a show stopper
