From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.py-melissa-climate: init at 2.1.2
Date: Wed, 20 Aug 2025 02:12:46 +0000
Message-ID: <432717.rc2286812339@nixpkgs.nixlore.dev>
In-Reply-To: <432717.patch.77ca22945cd2@nixpkgs.nixlore.dev>
References: <432717@nixpkgs.nixlore.dev> <432717.patch.77ca22945cd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432717#discussion_r2286812339
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-melissa-climate/default.nix b/pkgs/development/python-modules/py-melissa-climate/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "py-melissa-climate";
> +  version = "2.1.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {

Shouln't we use `fetchPypi`?
https://github.com/kennedyshead/py-melissa-climate/issues/7
