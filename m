From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gccNGPackages_15.gcc: Fetch more patches
Date: Sat, 23 Aug 2025 05:47:09 +0000
Message-ID: <436085.rc2295197938@nixpkgs.nixlore.dev>
In-Reply-To: <436085.patch.b58f15124be9@nixpkgs.nixlore.dev>
References: <436085@nixpkgs.nixlore.dev> <436085.patch.b58f15124be9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436085#discussion_r2295197938
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
> @@ -49,9 +50,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      url = "https://inbox.sourceware.org/gcc-patches/20250822234120.1988059-3-git@JohnEricson.me/raw";
> +      hash = "sha256-C5jUSyNchmZcE8RTXc2dHfCqNKuBHeiouLruK9UooSM=";
> +    })
> +    (fetchpatch {
> +      name = "find_a_program-search-with-machine-prefix.patch";
> +      url = "https://inbox.sourceware.org/gcc-patches/20250822234120.1988059-4-git@JohnEricson.me/raw";
> +      hash = "sha256-MwcO4OXPlcdaSYivsh5ru+Cfq6qybeAtgCgTEPGYg40=";
> +    })

When I rebased and adjusted to mailing list feedback, 3 patches became 4 patches.
