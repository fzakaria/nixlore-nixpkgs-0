From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: remove superfluous pythonOlder "3.7"
Date: Wed, 14 Jan 2026 11:21:08 +0000
Message-ID: <479981.rc2690039418@nixpkgs.nixlore.dev>
In-Reply-To: <479981.rc2689735554@nixpkgs.nixlore.dev>
References: <479981@nixpkgs.nixlore.dev> <479981.rc2689735554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479981#discussion_r2690039418
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rsa/default.nix b/pkgs/development/python-modules/rsa/default.nix
> @@ -20,10 +19,6 @@ buildPythonPackage rec {
>      hash = "sha256-PwaRe+ICy0UoguXSMSh3PFl5R+YAhJwNdNN9isadlJY=";
>    };
>  
> -  preConfigure = lib.optionalString (pythonOlder "3.7") ''
> -    substituteInPlace setup.py --replace "open('README.md')" "open('README.md',encoding='utf-8')"
> -  '';
> -

Good idea, I moved it to https://github.com/NixOS/nixpkgs/pull/480009.
