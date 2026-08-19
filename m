From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysmart: patch to support chardet v6
Date: Wed, 19 Aug 2026 19:50:41 +0000
Message-ID: <554203.rc3816233333@nixpkgs.nixlore.dev>
In-Reply-To: <554203.patch.2a5693d608d5@nixpkgs.nixlore.dev>
References: <554203@nixpkgs.nixlore.dev> <554203.patch.2a5693d608d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554203#discussion_r3816233333
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysmart/default.nix b/pkgs/development/python-modules/pysmart/default.nix
> @@ -21,6 +22,14 @@ buildPythonPackage rec {
>      hash = "sha256-A3SqSo7dUiHB3twlVxNb+7CWki1AZdxlYMQWDwCb9QQ=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      name = "chardet-v6-compat.patch";
> +      url = "https://github.com/truenas/py-SMART/commit/5ace5d1092120ea98025414754394b54970a2050.patch";

```suggestion
      url = "https://github.com/truenas/py-SMART/commit/5ace5d1092120ea98025414754394b54970a2050.patch?full_index=1";
```
if you want to use fetchpatch2
