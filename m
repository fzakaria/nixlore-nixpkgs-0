From: "just1602" <just1602@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.05] treewide: fix broken-string-escape
Date: Mon, 29 Dec 2025 13:35:34 +0000
Message-ID: <474906.rc2650991783@nixpkgs.nixlore.dev>
In-Reply-To: <474906.rc2650502345@nixpkgs.nixlore.dev>
References: <474906@nixpkgs.nixlore.dev> <474906.rc2650502345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474906#discussion_r2650991783
X-GitHub-Login: just1602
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

On master it was completely removed, but I can keep 2 backslahes.
