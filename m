From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dartsim: clean
Date: Wed, 20 Aug 2025 21:58:35 +0000
Message-ID: <432498.rc2289395230@nixpkgs.nixlore.dev>
In-Reply-To: <432498.patch.321ec8426d2f@nixpkgs.nixlore.dev>
References: <432498@nixpkgs.nixlore.dev> <432498.patch.321ec8426d2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432498#discussion_r2289395230
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dartsim/package.nix b/pkgs/by-name/da/dartsim/package.nix
> @@ -47,46 +52,43 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      url = "https://github.com/dartsim/dart/pull/1907.patch";
> +      hash = "sha256-T3992uD0Z36tTxlcFaikVaLt08N9EP4gOHP0Y2AFBzQ=";
> +    })
> +    # fix use of absolute CMake paths in .pc, merged upstream
> +    (fetchpatch {
> +      url = "https://github.com/dartsim/dart/pull/2006.patch";
> +      hash = "sha256-csWh0261nbnLWRPqq6QHlG54ANABFmOOrJqOtpGr5dQ=";
> +    })

For reproducibility please point at a commit url instead of a pr number url, and link to the PR in a comment. While i'm not aware of any way to change the patch post-merge it does not mean it is impossible.
