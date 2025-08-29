From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyinterp: init at 2025.8.1
Date: Fri, 29 Aug 2025 07:54:42 +0000
Message-ID: <437926.rc2309453404@nixpkgs.nixlore.dev>
In-Reply-To: <437926.patch.2fc384a4b6ab@nixpkgs.nixlore.dev>
References: <437926@nixpkgs.nixlore.dev> <437926.patch.2fc384a4b6ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437926#discussion_r2309453404
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyinterp/default.nix b/pkgs/development/python-modules/pyinterp/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +  # build inputs
> +  boost,
> +  blas,
> +  eigen,
> +  gtest,
> +  pybind11,
> +

```suggestion
  lib,
  stdenv,
  buildPythonPackage,
  fetchFromGitHub,
  
  # buildInputs
  boost,
  blas,
  eigen,
  gtest,
  pybind11,

  # build-system
  cmake,
  setuptools,
```

Nits. `lib` and `stdenv` should always go to the top. Then I usually sort inputs in the order in which they appear in the derivation.
