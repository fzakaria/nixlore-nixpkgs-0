From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.viaggiatreno-ha: init at 0.2.4
Date: Tue, 17 Feb 2026 16:46:06 +0000
Message-ID: <491098.rc2817999672@nixpkgs.nixlore.dev>
In-Reply-To: <491098.patch.77b7de2262ea@nixpkgs.nixlore.dev>
References: <491098@nixpkgs.nixlore.dev> <491098.patch.77b7de2262ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491098#discussion_r2817999672
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/viaggiatreno-ha/default.nix b/pkgs/development/python-modules/viaggiatreno-ha/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  aiohttp,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  pytestCheckHook,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {

Future contributions should use the `finalAttrs` pattern.
