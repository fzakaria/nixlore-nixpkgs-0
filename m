From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: set meta.pkgConfigModules
Date: Wed, 27 Aug 2025 11:13:15 +0000
Message-ID: <436445.rc2303621802@nixpkgs.nixlore.dev>
In-Reply-To: <436445.rc2296679658@nixpkgs.nixlore.dev>
References: <436445@nixpkgs.nixlore.dev> <436445.rc2296679658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436445#discussion_r2303621802
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
> @@ -126,6 +128,7 @@ stdenv.mkDerivation rec {
>        python-zstd = python3Packages.zstd;
>        haskell-zstd = haskellPackages.zstd;
>        haskell-hs-zstd = haskellPackages.hs-zstd;
> +      pkg-config = testers.hasPkgConfigModules { package = zstd; };

- https://github.com/NixOS/nixpkgs/pull/437481
