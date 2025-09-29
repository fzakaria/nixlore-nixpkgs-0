From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aseprite: 1.3.13 -> 1.3.15.3
Date: Mon, 29 Sep 2025 08:28:08 +0000
Message-ID: <445859.rc2387116864@nixpkgs.nixlore.dev>
In-Reply-To: <445859@nixpkgs.nixlore.dev>
References: <445859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445859#discussion_r2387116864
X-GitHub-Login: GaetanLepage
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

Why is that not working anymore?
