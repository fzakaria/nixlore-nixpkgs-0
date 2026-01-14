From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: remove superfluous pythonOlder "3.6"
Date: Wed, 14 Jan 2026 02:39:32 +0000
Message-ID: <479910.rc2688731781@nixpkgs.nixlore.dev>
In-Reply-To: <479910.patch.70f39947e184@nixpkgs.nixlore.dev>
References: <479910@nixpkgs.nixlore.dev> <479910.patch.70f39947e184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479910#discussion_r2688731781
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python2-modules/typing/default.nix b/pkgs/development/python2-modules/typing/default.nix
> @@ -23,12 +20,7 @@ buildPythonPackage rec {
>      sha256 = "13b4ad211f54ddbf93e5901a9967b1e07720c1d1b78d596ac6a439641aa1b130";
>    };
>  
> -  disabled = pythonAtLeast "3.5";

Am i crazy or...?

Checking `"3.x"` make no sense in `python2-modules`... right?
disabled on 3.5+, but no test in <3.6 ??
