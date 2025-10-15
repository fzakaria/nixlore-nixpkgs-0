From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages: transition from pytestFlagsArray (2nd round)
Date: Wed, 15 Oct 2025 00:54:26 +0000
Message-ID: <452102.rc2430851109@nixpkgs.nixlore.dev>
In-Reply-To: <452102.patch.3c5331225fb0@nixpkgs.nixlore.dev>
References: <452102@nixpkgs.nixlore.dev> <452102.patch.3c5331225fb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452102#discussion_r2430851109
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-image/default.nix b/pkgs/development/python-modules/scikit-image/default.nix
> @@ -105,12 +105,15 @@ let
> [...]
> -      "${installedPackageRoot}"
> +    pytestFlags = [
>        "--pyargs"
>        "skimage"
>      ];
>  
> +    enabledTestPaths = [
> +      "${installedPackageRoot}"

```suggestion
      installedPackageRoot
```
