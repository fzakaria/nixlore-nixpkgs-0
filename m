From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] audible-cli: 0.3.3 -> 0.4.0
Date: Thu, 23 Jul 2026 12:11:47 +0000
Message-ID: <544826.rc3637966633@nixpkgs.nixlore.dev>
In-Reply-To: <544826.patch.d2d52ab864d7@nixpkgs.nixlore.dev>
References: <544826@nixpkgs.nixlore.dev> <544826.patch.d2d52ab864d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544826#discussion_r3637966633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rsa/default.nix b/pkgs/development/python-modules/rsa/default.nix
> @@ -1,35 +1,27 @@
> [...]
> -  preCheck = ''
> -    sed -i '/addopts/d' tox.ini
> -  '';
> -
> -  nativeCheckInputs = [ pytestCheckHook ];
> -
> -  disabledTestPaths = [ "tests/test_mypy.py" ];
> +  # PyPi package does not include tests.

Especially with the package being unmaintained we absolutely want to run the tests to make sure it is not completely broken. Please fetch the commit from the last version instead.
