From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.curl-cffi: pin python-websockets at 12.0 and disable problematic tests
Date: Sun, 09 Nov 2025 21:07:06 +0000
Message-ID: <458241.rc2508325903@nixpkgs.nixlore.dev>
In-Reply-To: <458241.rc2508315272@nixpkgs.nixlore.dev>
References: <458241@nixpkgs.nixlore.dev> <458241.rc2508315272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458241#discussion_r2508325903
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/curl-cffi/default.nix b/pkgs/development/python-modules/curl-cffi/default.nix
> @@ -95,13 +96,6 @@ buildPythonPackage rec {
>      "tests/unittest"
>    ];
>  
> -  disabledTestPaths = [
> -    # test accesses network
> -    "tests/unittest/test_smoke.py::test_async"
> -    # Runs out of memory while testing
> -    "tests/unittest/test_websockets.py"

I don't have a strong opinion either way but if it's already in disabledTestPaths I'd leave it there.
