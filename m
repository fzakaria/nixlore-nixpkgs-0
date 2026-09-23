From: "kinnrai" <kinnrai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mlx{,-bin,-metal}: add Darwin wheel packaging
Date: Wed, 23 Sep 2026 02:45:19 +0000
Message-ID: <524484.rc4078578835@nixpkgs.nixlore.dev>
In-Reply-To: <524484.rc3771489056@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev> <524484.rc3771489056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484#discussion_r4078578835
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx-metal/default.nix b/pkgs/development/python-modules/mlx-metal/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildPythonPackage,
> +  fetchPypi,
> +  lib,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mlx-metal";
> +  version = "0.31.2";

Added a shared nix-update-script in [f8b2bde3c590](https://github.com/NixOS/nixpkgs/commit/f8b2bde3c5900c57165cf1de55472a13026cdc10). Either package’s update script now updates the shared version, all wheel hashes, and the matching test source together.
