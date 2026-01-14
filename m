From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: remove superfluous pythonOlder "3.6"
Date: Wed, 14 Jan 2026 08:20:05 +0000
Message-ID: <479910.rc2689434180@nixpkgs.nixlore.dev>
In-Reply-To: <479910.rc2688731781@nixpkgs.nixlore.dev>
References: <479910@nixpkgs.nixlore.dev> <479910.rc2688731781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479910#discussion_r2689434180
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python2-modules/typing/default.nix b/pkgs/development/python2-modules/typing/default.nix
> @@ -23,12 +20,7 @@ buildPythonPackage rec {
>      sha256 = "13b4ad211f54ddbf93e5901a9967b1e07720c1d1b78d596ac6a439641aa1b130";
>    };
>  
> -  disabled = pythonAtLeast "3.5";

It was weird to me that it checked for python 3 version in a python 2 package, I though it had some clever v3 to v2 compatibility or something and didn't want to bother with it as it was quite late.
Thank for cleaning it up :)
