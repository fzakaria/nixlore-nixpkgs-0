From: "kinnrai" <kinnrai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mlx{,-bin,-metal}: add Darwin wheel packaging
Date: Wed, 23 Sep 2026 02:52:04 +0000
Message-ID: <524484.rc4078615766@nixpkgs.nixlore.dev>
In-Reply-To: <524484.rc3771494066@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev> <524484.rc3771494066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484#discussion_r4078615766
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/bin.nix b/pkgs/development/python-modules/mlx/bin.nix
> @@ -0,0 +1,88 @@
> [...]
> +  mlx-metal,
> +  python,
> +  runCommand,
> +  stdenv,
> +}:
> +
> +let
> +  version = "0.31.2";

Both packages now use shared release metadata, and mlx-bin asserts that its mlx-metal dependency has the same version, including when overridden. See [f9273e0e9e1e](https://github.com/NixOS/nixpkgs/commit/f9273e0e9e1e9f72baf370960067213bc9a822f7).
