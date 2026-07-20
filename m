From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.inline-snapshot: 0.34.2 -> 0.36.0
Date: Mon, 20 Jul 2026 15:37:35 +0000
Message-ID: <543695.rc3615520816@nixpkgs.nixlore.dev>
In-Reply-To: <543695.patch.fa7a850096ad@nixpkgs.nixlore.dev>
References: <543695@nixpkgs.nixlore.dev> <543695.patch.fa7a850096ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543695#discussion_r3615520816
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inline-snapshot/default.nix b/pkgs/development/python-modules/inline-snapshot/default.nix
> @@ -62,16 +76,19 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "inline_snapshot" ];
>  
> -  disabledTestPaths = [
> -    # Tests don't play nice with pytest-xdist
> -    "tests/test_typing.py"

We don't need to test typing, please keep this.
