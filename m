From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: remove superfluous pythonOlder "3.7"
Date: Wed, 14 Jan 2026 11:37:15 +0000
Message-ID: <479981.rc2690088006@nixpkgs.nixlore.dev>
In-Reply-To: <479981.rc2689891487@nixpkgs.nixlore.dev>
References: <479981@nixpkgs.nixlore.dev> <479981.rc2689891487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479981#discussion_r2690088006
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ospd/default.nix b/pkgs/development/python-modules/ospd/default.nix
> @@ -9,15 +9,14 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "ospd";
>    version = "21.4.4";
>    format = "setuptools";
>  
> -  disabled = pythonOlder "3.7" || stdenv.hostPlatform.isDarwin;
> +  disabled = stdenv.hostPlatform.isDarwin;

Fixed it in https://github.com/NixOS/nixpkgs/pull/480015 and also applied this change there to avoid merge conflicts.
