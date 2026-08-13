From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mlx{,-bin,-metal}: add Darwin wheel packaging
Date: Thu, 13 Aug 2026 01:38:25 +0000
Message-ID: <524484.rc3771710795@nixpkgs.nixlore.dev>
In-Reply-To: <524484.patch.f9273e0e9e1e@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev> <524484.patch.f9273e0e9e1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484#discussion_r3771710795
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx-metal/default.nix b/pkgs/development/python-modules/mlx-metal/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Prebuilt Metal runtime for MLX";
> +    homepage = "https://github.com/ml-explore/mlx";
> +    changelog = "https://github.com/ml-explore/mlx/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ kinnrai ];

If you don't mind, I would love to also be on this list since I maintain the cpu package and some of `mlx` consumers in the tree, so I would be interested in helping out.
