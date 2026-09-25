From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mlx{,-bin,-metal}: add Darwin wheel packaging
Date: Fri, 25 Sep 2026 15:25:55 +0000
Message-ID: <524484.rc4106015605@nixpkgs.nixlore.dev>
In-Reply-To: <524484.patch.07f0d85e7d8e@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev> <524484.patch.07f0d85e7d8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484#discussion_r4106015605
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/metal.nix b/pkgs/development/python-modules/mlx/metal.nix
> @@ -0,0 +1,49 @@
> [...]
> +    updateScript = callPackage ./update-wheels.nix { };
> +  };
> +
> +  meta = {
> +    description = "Prebuilt Metal runtime for MLX";
> +    homepage = "https://github.com/ml-explore/mlx";
> +    changelog = "https://github.com/ml-explore/mlx/releases/tag/v${version}";
> +    license = lib.licenses.mit;

There's also metal_cpp inside the package that is `asl20`.
