From: "kinnrai" <kinnrai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mlx{,-bin,-metal}: add Darwin wheel packaging
Date: Wed, 23 Sep 2026 03:45:52 +0000
Message-ID: <524484.rc4078850507@nixpkgs.nixlore.dev>
In-Reply-To: <524484.rc3771710795@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev> <524484.rc3771710795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484#discussion_r4078850507
X-GitHub-Login: kinnrai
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

Of course, thanks for offering to help! Added you to both packages in [d33463b40505](https://github.com/NixOS/nixpkgs/commit/d33463b40505ddde0edde1461e1429967f2aabad).
