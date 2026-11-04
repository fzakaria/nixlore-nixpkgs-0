From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdf5_2: 2.2.0 -> 2.2.0-unstable-2026-11-04
Date: Wed, 04 Nov 2026 09:10:34 +0000
Message-ID: <583109.rc4465718519@nixpkgs.nixlore.dev>
In-Reply-To: <583109.patch.6c357957658a@nixpkgs.nixlore.dev>
References: <583109@nixpkgs.nixlore.dev> <583109.patch.6c357957658a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583109#discussion_r4465718519
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
> @@ -60,6 +61,11 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    patches = [
>      ./reproducible-build.patch
> +    (fetchpatch {
> +      name = "CVE-2026-19026_CVE-2026-19027_CVE-2026-19028";
> +      url = "https://patch-diff.githubusercontent.com/raw/HDFGroup/hdf5/pull/6685.patch";

I thought that usually we prefer https://github.com/HDFGroup/hdf5/commit/5933130b610c7bd6e66fe93c2798b97e3f3188c8.patch - I've never seen this kind of GitHub link before.
