From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cp2k: 2025.2 -> 2026.1, update tblite, multicharge, dftd4, jonquil
Date: Fri, 19 Jun 2026 06:58:14 +0000
Message-ID: <532430.rc3440779107@nixpkgs.nixlore.dev>
In-Reply-To: <532430.rc3437081267@nixpkgs.nixlore.dev>
References: <532430@nixpkgs.nixlore.dev> <532430.rc3437081267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532430#discussion_r3440779107
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/df/dftd4/package.nix b/pkgs/by-name/df/dftd4/package.nix
> @@ -26,21 +26,18 @@ assert (
> [...]
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-dixPCLH5dWkE2/7ghGEXJmX2/g1DN30dB4jX2d7fmio=";
> +    hash = "sha256-uKjNOIza3/I0oREp88oFESoNqEdumo1AztIjcrVb1O8=";
>    };
>  
>    patches = [
> -    # Make sure fortran headers are installed directly in /include
> -    ./fortran-module-dir.patch

No it has been renamed to `build-paths.patch`
