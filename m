From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: remove superfluous pythonOlder "3.6"
Date: Wed, 14 Jan 2026 02:21:43 +0000
Message-ID: <479910.rc2688706721@nixpkgs.nixlore.dev>
In-Reply-To: <479910.patch.f6afe94e92bc@nixpkgs.nixlore.dev>
References: <479910@nixpkgs.nixlore.dev> <479910.patch.f6afe94e92bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479910#discussion_r2688706721
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/augmax/default.nix b/pkgs/development/python-modules/augmax/default.nix
> @@ -14,8 +13,6 @@ buildPythonPackage rec {
>    version = "0.3.3";
>    pyproject = true;
>  
> -  disbaled = pythonOlder "3.6";

The rebuild is cased by this being a typo: dis**ba**led :D

```console
nixpkgs ❯ nix-diff /nix/store/11csc2l0zvvjjywmgkc65limb7v6wkmy-python3.14-augmax-0.3.3.drv /nix/store/9bxzdg5vkjn5d9w9fd0kh220xfqd4zvw-python3.14-augmax-0.3.3.drv
- /nix/store/11csc2l0zvvjjywmgkc65limb7v6wkmy-python3.14-augmax-0.3.3.drv:{out}
+ /nix/store/9bxzdg5vkjn5d9w9fd0kh220xfqd4zvw-python3.14-augmax-0.3.3.drv:{out}
• The environments do not match:
    + disbaled=
```
