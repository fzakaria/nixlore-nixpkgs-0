From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.questionary: 2.1.0 -> 2.1.1
Date: Sat, 13 Sep 2025 19:00:12 +0000
Message-ID: <438375.rc2346898964@nixpkgs.nixlore.dev>
In-Reply-To: <438375.patch.a4ebe2ee6fc3@nixpkgs.nixlore.dev>
References: <438375@nixpkgs.nixlore.dev> <438375.patch.a4ebe2ee6fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438375#discussion_r2346898964
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-fx/default.nix b/pkgs/development/python-modules/python-fx/default.nix
> @@ -81,6 +81,14 @@ buildPythonPackage rec {
>    # FAILED tests/test_event_loops.py::TwistedEventLoopTest::test_run - AssertionError: 'callback called with future outcome: True' not found in ['...
>    doCheck = !stdenv.hostPlatform.isDarwin;
>  
> +  disabledTests = [
> +    # AttributeError: 'Frame' object has no attribute '_Frame__super'

https://github.com/cielong/pyfx/pull/148
