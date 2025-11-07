From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pmdarima: disable broken tests
Date: Fri, 07 Nov 2025 03:38:47 +0000
Message-ID: <459326.rc2501569595@nixpkgs.nixlore.dev>
In-Reply-To: <459326.rc2501514611@nixpkgs.nixlore.dev>
References: <459326@nixpkgs.nixlore.dev> <459326.rc2501514611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459326#discussion_r2501569595
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pmdarima/default.nix b/pkgs/development/python-modules/pmdarima/default.nix
> @@ -22,8 +22,6 @@ buildPythonPackage rec {
>    version = "2.0.4";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.7";

*sigh* $BADWORD. 

Fixed.
