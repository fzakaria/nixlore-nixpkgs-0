From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dartsim: clean
Date: Thu, 21 Aug 2025 06:38:51 +0000
Message-ID: <432498.rc2290001104@nixpkgs.nixlore.dev>
In-Reply-To: <432498.rc2289395230@nixpkgs.nixlore.dev>
References: <432498@nixpkgs.nixlore.dev> <432498.rc2289395230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432498#discussion_r2290001104
X-GitHub-Login: nim65s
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

Done, thanks for the review !
