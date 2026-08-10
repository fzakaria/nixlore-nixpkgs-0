From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.flashinfer-python: 0.6.4 -> 0.7.1
Date: Mon, 10 Aug 2026 15:37:59 +0000
Message-ID: <526691.rc3750996752@nixpkgs.nixlore.dev>
In-Reply-To: <526691.patch.16ab6ece83e6@nixpkgs.nixlore.dev>
References: <526691@nixpkgs.nixlore.dev> <526691.patch.16ab6ece83e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526691#discussion_r3750996752
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flashinfer-python/default.nix b/pkgs/development/python-modules/flashinfer-python/default.nix
> @@ -77,31 +94,65 @@ buildPythonPackage (finalAttrs: {
>    #
>    # Here we use opt for the AOT version.
>    preConfigure = ''
> -    export FLASHINFER_ENABLE_AOT=1
> +    # export FLASHINFER_ENABLE_AOT=0

?
