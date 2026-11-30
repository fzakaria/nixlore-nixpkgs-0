From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp, pyarrow: 24.0.0 -> 26.0.1
Date: Mon, 30 Nov 2026 20:09:06 +0000
Message-ID: <592017.rc4744830738@nixpkgs.nixlore.dev>
In-Reply-To: <592017.patch.fcdd6f64be95@nixpkgs.nixlore.dev>
References: <592017@nixpkgs.nixlore.dev> <592017.patch.fcdd6f64be95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592017#discussion_r4744830738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
> @@ -76,11 +74,11 @@ buildPythonPackage rec {
> [...]
> -    PYARROW_BUNDLE_ARROW_CPP_HEADERS = zero_or_one false;
>  
> -    PYARROW_CMAKE_OPTIONS = toString [
> -      "-DCMAKE_INSTALL_RPATH=${arrow-cpp}/lib"
> -    ];
> +    # scikit-build-core build backend; PYARROW_CMAKE_OPTIONS is no longer
> +    # supported (deprecated with the 24.0.0 migration to scikit-build-core),
> +    # extra CMake arguments go through CMAKE_ARGS instead.

```suggestion
```
That is irrelevant after this update and at most something for the commit message
