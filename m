From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ingredient-parser-nlp: 2.3.0 -> 2.4.0
Date: Fri, 14 Nov 2025 10:35:50 +0000
Message-ID: <461525.rc2526982853@nixpkgs.nixlore.dev>
In-Reply-To: <461525.patch.6b574d5ec0e9@nixpkgs.nixlore.dev>
References: <461525@nixpkgs.nixlore.dev> <461525.patch.6b574d5ec0e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461525#discussion_r2526982853
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ingredient-parser-nlp/default.nix b/pkgs/development/python-modules/ingredient-parser-nlp/default.nix
> @@ -15,14 +15,14 @@
>  }:
>  buildPythonPackage rec {
>    pname = "ingredient-parser-nlp";
> -  version = "2.3.0";
> +  version = "2.4.0";
>    pyproject = true;

From https://github.com/strangetom/ingredient-parser/blob/master/CHANGELOG.md#240:

> - Drop support for Python 3.10.

```suggestion

  disabled = pythonOlder "3.11";

```
