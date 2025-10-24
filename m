From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Fri, 24 Oct 2025 20:54:35 +0000
Message-ID: <445672.rc2461958042@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2454444091@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2454444091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2461958042
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -205,10 +274,15 @@ in
>    # of `meta.pkgConfigModules`. This option defaults to false for now, since
>    # this metadata is far from complete in nixpkgs.
>    __onlyPropagateKnownPkgConfigModules ? false,
> +
> +  externalInterpreterTemplateHaskell ? isCross && crossSupport.canProxyTH pname,

Done
