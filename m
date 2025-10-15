From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfitsio: 4.6.2 -> 4.6.3
Date: Wed, 15 Oct 2025 02:28:36 +0000
Message-ID: <450323.rc2430947868@nixpkgs.nixlore.dev>
In-Reply-To: <450323.patch.9b88db68bc77@nixpkgs.nixlore.dev>
References: <450323@nixpkgs.nixlore.dev> <450323.patch.9b88db68bc77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450323#discussion_r2430947868
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfitsio/package.nix b/pkgs/by-name/cf/cfitsio/package.nix
> @@ -30,12 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    patches = [
>      ./cfitsio-pc-cmake.patch
> -
> -    (fetchpatch {

Remove `fetchpatch` from the inputs.
