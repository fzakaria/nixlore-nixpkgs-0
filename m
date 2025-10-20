From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openblas: 0.3.30 -> 0.3.31
Date: Mon, 20 Oct 2025 19:18:34 +0000
Message-ID: <450106.rc2445888315@nixpkgs.nixlore.dev>
In-Reply-To: <450106.patch.e015f2cc80fc@nixpkgs.nixlore.dev>
References: <450106@nixpkgs.nixlore.dev> <450106.patch.e015f2cc80fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450106#discussion_r2445888315
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -198,6 +198,7 @@ stdenv.mkDerivation rec {
>      # Remove this once https://github.com/OpenMathLib/OpenBLAS/issues/5414 is
>      # resolved.
>      ./disable-sme-sgemm-kernel.patch
> +    ./0001-Fix-cross-compilation-for-x86-targets-from-non-x86.patch

could you include a link to the https://github.com/OpenMathLib/OpenBLAS/pull/5495 to make it easier to track the status of this patch (e.g. makes it easy to tell, next time the package is updated, if it's OK to remove this patch).

since it's been merged upstream, you could even `fetchpatch` it -- if you prefer.
