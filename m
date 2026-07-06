From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: set passthru.tests to important dependent packages
Date: Mon, 06 Jul 2026 13:46:27 +0000
Message-ID: <538781.rc3529361668@nixpkgs.nixlore.dev>
In-Reply-To: <538781.patch.353ed9b9b2dd@nixpkgs.nixlore.dev>
References: <538781@nixpkgs.nixlore.dev> <538781.patch.353ed9b9b2dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538781#discussion_r3529361668
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
> @@ -202,7 +206,17 @@ buildPythonPackage (finalAttrs: {
>      coreIncludeInnerDir = "${python.sitePackages}/numpy/_core/include";
>      coreIncludeDir = "${finalAttrs.finalPackage}/${finalAttrs.finalPackage.passthru.coreIncludeInnerDir}";
>      tests = {
> -      inherit sage;
> +      # NOTE: It is important to check these central dependnt packages when

```suggestion
      # NOTE: It is important to check these central dependent packages when
```
