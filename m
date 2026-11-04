From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdf5_2: 2.2.0 -> 2.2.0-unstable-2026-11-04
Date: Wed, 04 Nov 2026 09:11:09 +0000
Message-ID: <583109.rc4465724618@nixpkgs.nixlore.dev>
In-Reply-To: <583109.patch.6c357957658a@nixpkgs.nixlore.dev>
References: <583109@nixpkgs.nixlore.dev> <583109.patch.6c357957658a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583109#discussion_r4465724618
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

Kind of a weird name no? How about linking to the CVE, or to the upstream issue or PR (in a Nix comment)?
