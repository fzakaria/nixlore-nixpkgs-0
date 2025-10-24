From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Fri, 24 Oct 2025 20:53:59 +0000
Message-ID: <445672.rc2461956495@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2454441218@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2454441218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2461956495
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -10,12 +10,81 @@
> [...]
> +    # TODO: grab host iserv-proxy from the "original" package set without TH support, then have host TH support on the "real" package set.
> +    iservProxyDependency =
> +      pname:
> +      builtins.elem pname [
> +        "iserv-proxy"
> +        "libiserv"
> +        "network"
> +      ];

Done
