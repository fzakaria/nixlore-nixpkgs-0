From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.inline-snapshot: 0.34.2 -> 0.36.0
Date: Tue, 18 Aug 2026 19:21:22 +0000
Message-ID: <543695.rc3807202779@nixpkgs.nixlore.dev>
In-Reply-To: <543695.rc3615520816@nixpkgs.nixlore.dev>
References: <543695@nixpkgs.nixlore.dev> <543695.rc3615520816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543695#discussion_r3807202779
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

I think disabling and updating the comment is a good idea, so we don't need to add mypy and pyright.
