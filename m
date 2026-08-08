From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nccl4py: init at 0.3.0
Date: Sat, 08 Aug 2026 10:19:20 +0000
Message-ID: <550442.rc3740488485@nixpkgs.nixlore.dev>
In-Reply-To: <550442.patch.be4c1d6d80e9@nixpkgs.nixlore.dev>
References: <550442@nixpkgs.nixlore.dev> <550442.patch.be4c1d6d80e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550442#discussion_r3740488485
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nccl4py/default.nix b/pkgs/development/python-modules/nccl4py/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  setuptools,
> +  lib,
> +  cuda-core,
> +  numpy,
> +  packaging,
> +  pythonOlder,
> +  typing-extensions,
> +  pytestCheckHook,

```suggestion
  lib,
  buildPythonPackage,
  cudaPackages,
  addDriverRunpath,

  # build-system 
  cython,
  setuptools,

  # dependencies
  cuda-core,
  numpy,
  packaging,
  pythonOlder,
  typing-extensions,

  # tests
  pytestCheckHook,
```
nit
