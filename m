From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.05] treewide: fix broken-string-escape
Date: Mon, 29 Dec 2025 09:02:50 +0000
Message-ID: <474906.rc2650502345@nixpkgs.nixlore.dev>
In-Reply-To: <474906.patch.83b3d3dfe256@nixpkgs.nixlore.dev>
References: <474906@nixpkgs.nixlore.dev> <474906.patch.83b3d3dfe256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474906#discussion_r2650502345
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipydatawidgets/default.nix b/pkgs/development/python-modules/ipydatawidgets/default.nix
> @@ -48,7 +48,7 @@ buildPythonPackage rec {
>      "--deselect=ipydatawidgets/tests/test_ndarray_trait.py::test_dtype_coerce"
>  
>      # https://github.com/vidartf/ipydatawidgets/issues/63
> -    "--deselect=examples/test.ipynb::Cell\\\ 3"
> +    "--deselect=examples/test.ipynb::Cell 3"

This was a `\ `, so unless the backslash was erroneous in the first place `\\ ` would correct here
