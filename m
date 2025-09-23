From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Tue, 23 Sep 2025 13:25:24 +0000
Message-ID: <441728.rc2372332712@nixpkgs.nixlore.dev>
In-Reply-To: <441728.rc2368587717@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev> <441728.rc2368587717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#discussion_r2372332712
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -78,13 +100,51 @@ buildPythonPackage rec {
> [...]
> +      let
> +        cudaPackages312 = cudaPackages.overrideScope (
> +          final: prev: {
> +            python3Packages = python.pkgs;
> +          }
> +        );
> +      in
> +      cudaPackages312.writeGpuTestPython

Merged, thank you.
