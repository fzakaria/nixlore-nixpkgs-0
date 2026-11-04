From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdf5_2: 2.2.0 -> 2.2.0-unstable-2026-11-04
Date: Wed, 04 Nov 2026 14:14:41 +0000
Message-ID: <583109.rc4468617166@nixpkgs.nixlore.dev>
In-Reply-To: <583109.rc4465724618@nixpkgs.nixlore.dev>
References: <583109@nixpkgs.nixlore.dev> <583109.rc4465724618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583109#discussion_r4468617166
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

> If it is a single CVE we use "[CVE-2026-19026](https://github.com/advisories/GHSA-fr64-5gr2-c3jj)" as a name. So this is just as descriptive?

I guess it is not too bad now that there's a link which lists those CVEs.
