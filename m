From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mlx{,-bin,-metal}: add Darwin wheel packaging
Date: Thu, 13 Aug 2026 00:46:57 +0000
Message-ID: <524484.rc3771494066@nixpkgs.nixlore.dev>
In-Reply-To: <524484.patch.79b4a3dc4da6@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev> <524484.patch.79b4a3dc4da6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484#discussion_r3771494066
X-GitHub-Login: booxter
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

I assume this version should be synchronized with `mlx-metal`, no? How can we make sure that they are compatible?
