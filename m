From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openblas: 0.3.30 -> 0.3.31
Date: Sun, 18 Jan 2026 23:56:57 +0000
Message-ID: <450106.rc2702880437@nixpkgs.nixlore.dev>
In-Reply-To: <450106.rc2445888315@nixpkgs.nixlore.dev>
References: <450106@nixpkgs.nixlore.dev> <450106.rc2445888315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450106#discussion_r2702880437
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -198,6 +198,7 @@ stdenv.mkDerivation rec {
>      # Remove this once https://github.com/OpenMathLib/OpenBLAS/issues/5414 is
>      # resolved.
>      ./disable-sme-sgemm-kernel.patch
> +    ./0001-Fix-cross-compilation-for-x86-targets-from-non-x86.patch

Since the author of the PR doesn't respond, and this patch and other already included patches are part of the 0.3.31 upstream release, I pushed here these changes.
