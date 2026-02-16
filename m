From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: 153 -> 154.3
Date: Mon, 16 Feb 2026 18:54:56 +0000
Message-ID: <488275.rc2813705164@nixpkgs.nixlore.dev>
In-Reply-To: <488275.patch.058e24c9becd@nixpkgs.nixlore.dev>
References: <488275@nixpkgs.nixlore.dev> <488275.patch.058e24c9becd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488275#discussion_r2813705164
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mindustry/package.nix b/pkgs/by-name/mi/mindustry/package.nix
> @@ -93,7 +93,7 @@ stdenv.mkDerivation {
>    '';
>  
>    patches = [
> -    ./0001-fix-include-path-for-SDL2-on-linux.patch
> +    ./copy-unsafe-stuff.patch

This could use a comment like:

> Fixes a build system issue where the classes `UnsafeBuffers` and `Java16Buffers` get built and copied multiple times, which causes conflicts when zipping up the final arc-core jar.
