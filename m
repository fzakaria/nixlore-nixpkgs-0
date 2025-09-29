From: "koffydrop" <koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aseprite: 1.3.13 -> 1.3.15.3
Date: Mon, 29 Sep 2025 14:26:02 +0000
Message-ID: <445859.rc2388194634@nixpkgs.nixlore.dev>
In-Reply-To: <445859.rc2387116864@nixpkgs.nixlore.dev>
References: <445859@nixpkgs.nixlore.dev> <445859.rc2387116864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445859#discussion_r2388194634
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
> @@ -116,9 +118,7 @@ clangStdenv.mkDerivation (finalAttrs: {
>      "-DUSE_SHARED_FREETYPE=ON"
>      "-DUSE_SHARED_GIFLIB=ON"
>      "-DUSE_SHARED_HARFBUZZ=ON"
> -    "-DUSE_SHARED_JPEGLIB=ON"
>      "-DUSE_SHARED_LIBPNG=ON"
> -    "-DUSE_SHARED_LIBWEBP=ON"

CMake warns they're unused flags
