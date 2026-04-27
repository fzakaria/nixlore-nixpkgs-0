From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.test2ref: 1.1.1 -> 1.2.3
Date: Mon, 27 Apr 2026 15:10:59 +0000
Message-ID: <513821.rc3148308113@nixpkgs.nixlore.dev>
In-Reply-To: <513821.rc3148135422@nixpkgs.nixlore.dev>
References: <513821@nixpkgs.nixlore.dev> <513821.rc3148135422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513821#discussion_r3148308113
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/test2ref/default.nix b/pkgs/development/python-modules/test2ref/default.nix
> @@ -35,6 +35,13 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  disabledTests = [
> +    # AssertionError:
> +    # Only in /build/pytest-of-nixbld/pytest-0/test_known0/ref: file0.txt
> +    # Only in /build/pytest-of-nixbld/pytest-0/test_known0/ref: sub0

That's totally legitimate. but I thought you are the maintainer of this package:

https://github.com/NixOS/nixpkgs/blob/7b74e320f417dfdf93fffb2a4c102a3ac6e054bc/pkgs/development/python-modules/test2ref/default.nix#L43
