From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.numpy_1: unpin Cython
Date: Wed, 20 Aug 2025 11:35:02 +0000
Message-ID: <435176.rc2287885533@nixpkgs.nixlore.dev>
In-Reply-To: <435176.patch.c372b7f2f53c@nixpkgs.nixlore.dev>
References: <435176@nixpkgs.nixlore.dev> <435176.patch.c372b7f2f53c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435176#discussion_r2287885533
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/1.nix b/pkgs/development/python-modules/numpy/1.nix
> @@ -94,6 +94,7 @@ buildPythonPackage rec {
>        --replace 'py.full_path()' "'python'"
> 
>      substituteInPlace pyproject.toml \
> +      --replace-fail "Cython>=0.29.34,<3.1" Cython \

Any reason why the Cython replacement is not quoted? I mean i suppose it works, but was this intended to be unquoted?
