From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] watchman: 2025.10.13.00 -> 2026.01.19.00
Date: Thu, 22 Jan 2026 04:55:52 +0000
Message-ID: <481833.rc2715301933@nixpkgs.nixlore.dev>
In-Reply-To: <481833.patch.fab4c00758c5@nixpkgs.nixlore.dev>
References: <481833@nixpkgs.nixlore.dev> <481833.patch.fab4c00758c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481833#discussion_r2715301933
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
> @@ -130,7 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
>    patches = [
>      # Install the certificate files used by `libfolly_test_util` rather
>      # than leaving a dangling reference to the build directory in the
> -    # `dev` output’s CMake files.
> +    # `dev` output's CMake files.

Accidental change?
