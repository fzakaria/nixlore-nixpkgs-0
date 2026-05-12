From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.multiscale-spatial-image: fix build
Date: Tue, 12 May 2026 09:22:16 +0000
Message-ID: <516443.rc3225216962@nixpkgs.nixlore.dev>
In-Reply-To: <516443.patch.10774551da53@nixpkgs.nixlore.dev>
References: <516443@nixpkgs.nixlore.dev> <516443.patch.10774551da53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516443#discussion_r3225216962
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/itkwasm-downsample-wasi/default.nix b/pkgs/development/python-modules/itkwasm-downsample-wasi/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "itkwasm-downsample-wasi";
> +  version = "1.8.1";
> +  pyproject = true;
> +
> +  src = fetchPypi {

Why not `fetchFromGitHub`?
