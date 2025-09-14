From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.pybind11: 2.13.6 -> 3.0.1
Date: Sun, 14 Sep 2025 21:06:09 +0000
Message-ID: <442242.rc2347578200@nixpkgs.nixlore.dev>
In-Reply-To: <442242.rc2342884173@nixpkgs.nixlore.dev>
References: <442242@nixpkgs.nixlore.dev> <442242.rc2342884173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442242#discussion_r2347578200
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
> @@ -29,84 +30,84 @@ let
> [...]
> +  passthru = {
> +    # scikit-build-core's tests depend upon pybind11, and hence introduce
> +    # infinite recursion. To avoid this, we define here a scikit-build-core
> +    # derivation that doesn't depend on pybind11, and use it for pybind11's
> +    # build-system.
> +    scikit-build-core-no-tests = scikit-build-core.overridePythonAttrs (old: {
> +      doInstallCheck = false;
> +      nativeCheckInputs = [ ];

Done.
