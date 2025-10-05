From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyocr: disable cuneiform support, cuneiform: fix CMake 4 build and soft-deprecate
Date: Sun, 05 Oct 2025 20:51:23 +0000
Message-ID: <448868.rc2404662545@nixpkgs.nixlore.dev>
In-Reply-To: <448868.rc2404650014@nixpkgs.nixlore.dev>
References: <448868@nixpkgs.nixlore.dev> <448868.rc2404650014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448868#discussion_r2404662545
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cuneiform/package.nix b/pkgs/by-name/cu/cuneiform/package.nix
> @@ -7,6 +7,7 @@
>    testers,
>  }:
>  
> +# Deprecated: unmaintained, no consumers in nixpkgs as of 2025-10-05, and doesn't compile with gcc 15.
>  stdenv.mkDerivation (finalAttrs: {

I understand, thank you
