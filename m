From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: mark as broken haskellPackages last successful Hydra build from 2015 to 2024
Date: Sat, 08 Nov 2025 15:50:41 +0000
Message-ID: <459465.rc2506988707@nixpkgs.nixlore.dev>
In-Reply-To: <459465.patch.3316cb74c71f@nixpkgs.nixlore.dev>
References: <459465@nixpkgs.nixlore.dev> <459465.patch.3316cb74c71f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459465#discussion_r2506988707
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -341,6 +341,33 @@ self: super:
> [...]
> +    error-codes = markBroken super.error-codes;
> +    epub-metadata = markBroken super.epub-metadata;
> +    HsHTSLib = markBroken super.HsHTSLib;
> +    zlib-bytes = markBroken super.zlib-bytes;
> +    # 2025-11-07: Broken since 2024 - https://github.com/NixOS/nixpkgs/pull/459465
> +    bytestring-encoding = markBroken super.bytestring-encoding;
> +    duckdb-haskell = markBroken super.duckdb-haskell;
> +    freetype2 = markBroken super.freetype2;

You can mark this as broken on aarch64-linux as well, https://github.com/NixOS/nixpkgs/pull/459465/files#r2506985396, https://github.com/dagit/freetype2/issues/10
