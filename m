From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.cccl: build from source
Date: Fri, 13 Nov 2026 08:03:07 +0000
Message-ID: <587421.rc4561007670@nixpkgs.nixlore.dev>
In-Reply-To: <587421.patch.d9e0a5fce33b@nixpkgs.nixlore.dev>
References: <587421@nixpkgs.nixlore.dev> <587421.patch.d9e0a5fce33b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587421#discussion_r4561007670
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cccl/tests/export.nix b/pkgs/development/cuda-modules/packages/cccl/tests/export.nix
> @@ -0,0 +1,56 @@
> +{
> +  cccl,
> +  cmake,
> +  stdenv,
> +}:
> +# Runs upstream's test of the installed CMake packages: each package must be found with find_package, and its version
> +# must match the version macro in its headers.
> +stdenv.mkDerivation {

```suggestion
backendStdenv.mkDerivation {
```
Even though it shouldn't matter too much here.
