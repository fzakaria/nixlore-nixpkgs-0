From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.magika: refactor
Date: Sun, 07 Dec 2025 17:46:28 +0000
Message-ID: <468596.rc2596474142@nixpkgs.nixlore.dev>
In-Reply-To: <468596.patch.7303fc6ced8b@nixpkgs.nixlore.dev>
References: <468596@nixpkgs.nixlore.dev> <468596.patch.7303fc6ced8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468596#discussion_r2596474142
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/magika/default.nix b/pkgs/development/python-modules/magika/default.nix
> @@ -21,14 +22,23 @@ buildPythonPackage rec {
>    pyproject = true;
>    disabled = pythonOlder "3.9";

```suggestion
```
