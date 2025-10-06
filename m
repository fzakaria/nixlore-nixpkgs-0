From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-graphics-compiler: fix build with cmake 4
Date: Mon, 06 Oct 2025 19:12:49 +0000
Message-ID: <449133.rc2408063762@nixpkgs.nixlore.dev>
In-Reply-To: <449133.patch.ac194b0e0dd1@nixpkgs.nixlore.dev>
References: <449133@nixpkgs.nixlore.dev> <449133.patch.ac194b0e0dd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449133#discussion_r2408063762
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-graphics-compiler/package.nix b/pkgs/by-name/in/intel-graphics-compiler/package.nix
> @@ -58,6 +59,17 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  patches = [
> +    # Raise minimum CMake version to 3.5
> +    # https://github.com/intel/intel-graphics-compiler/pull/364
> +    (fetchpatch {
> +      url = "https://github.com/intel/intel-graphics-compiler/pull/364/commits/bc76a7087e4621269bdf9080581088a6c8f6b3a6.patch";

URL no longer works (see: https://github.com/intel/intel-graphics-compiler/pull/364#issuecomment-3373236106)
