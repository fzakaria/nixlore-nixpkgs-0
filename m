From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openblas: 0.3.30 -> 0.3.31
Date: Mon, 27 Oct 2025 22:56:22 +0000
Message-ID: <450106.rc2467345194@nixpkgs.nixlore.dev>
In-Reply-To: <450106.rc2445888315@nixpkgs.nixlore.dev>
References: <450106@nixpkgs.nixlore.dev> <450106.rc2445888315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450106#discussion_r2467345194
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -198,6 +198,7 @@ stdenv.mkDerivation rec {
>      # Remove this once https://github.com/OpenMathLib/OpenBLAS/issues/5414 is
>      # resolved.
>      ./disable-sme-sgemm-kernel.patch
> +    ./0001-Fix-cross-compilation-for-x86-targets-from-non-x86.patch

I think we should pretty strongly prefer to `fetchpatch` this since it was accepted upstream.
