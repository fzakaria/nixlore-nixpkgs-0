From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdf5_2: 2.2.0 -> 2.2.0-unstable-2026-11-04
Date: Wed, 04 Nov 2026 09:54:29 +0000
Message-ID: <583109.rc4466115736@nixpkgs.nixlore.dev>
In-Reply-To: <583109.rc4465718519@nixpkgs.nixlore.dev>
References: <583109@nixpkgs.nixlore.dev> <583109.rc4465718519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583109#discussion_r4466115736
X-GitHub-Login: markuskowa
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

ok. in that case we only need one commit. I changed it.
However, for PRs with multiple commits, this format is more convenient since it produces a diff for the whole PR.
