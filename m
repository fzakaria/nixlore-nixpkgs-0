From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages: 7.1.1 -> 7.2.0
Date: Mon, 02 Mar 2026 08:34:40 +0000
Message-ID: <484792.rc2871148756@nixpkgs.nixlore.dev>
In-Reply-To: <484792.patch.3bc0e6a4c5fc@nixpkgs.nixlore.dev>
References: <484792@nixpkgs.nixlore.dev> <484792.patch.3bc0e6a4c5fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484792#discussion_r2871148756
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/tensile/default.nix b/pkgs/development/rocm-modules/tensile/default.nix
> @@ -58,8 +58,9 @@ buildPythonPackage rec {
>      ./tensile-create-library-dont-copy-twice.diff
>      (fetchpatch {
>        # [PATCH] Extend Tensile HIP ISA compatibility
> -      sha256 = "sha256-d+fVf/vz+sxGqJ96vuxe0jRMgbC5K6j5FQ5SJ1e3Sl8=";
> -      url = "https://github.com/GZGavinZhao/Tensile/commit/855cb15839849addb0816a6dde45772034a3e41f.patch";
> +      sha256 = "sha256-ZHXNYSeLkhhNDaIfdqQm68Pxmh1shUL7mAVmh8/I6Xk=";

`sha256` -> `hash` (not-important)
