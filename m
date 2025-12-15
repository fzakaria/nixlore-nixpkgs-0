From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gdal: 3.11.4 -> 3.12.0
Date: Mon, 15 Dec 2025 18:33:40 +0000
Message-ID: <462971.rc2620435204@nixpkgs.nixlore.dev>
In-Reply-To: <462971.patch.85e73c9580d0@nixpkgs.nixlore.dev>
References: <462971@nixpkgs.nixlore.dev> <462971.patch.85e73c9580d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462971#discussion_r2620435204
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -216,22 +216,16 @@ let
> [...]
> +    rev = "2dd72c102a0a95794c0cc3e7da1843bc67537f6e";
> +    hash = "sha256-dLphF4h/QkO/lSVEmVUPuRRGDU5SRhNLoxXxHWpINbU=";
>    };
>  
>    patches = [
> -    # fixes for gdal 10
> -    # https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/merge_requests/1056
> -    (fetchpatch {

~Remove from inputs.~
Never mind, there's another `fetchpatch` as part of otb-itk.
