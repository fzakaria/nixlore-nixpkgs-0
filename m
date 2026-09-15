From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torchrunx: init at 0.4.0, python3Packages.rsl-rl-lib: init at 5.4.2, python3Packages.mujoco-warp: init at 3.13.0, python3Packages.mjviser: init at 0.0.14, mujoco: install plugins
Date: Tue, 15 Sep 2026 21:21:45 +0000
Message-ID: <563696.rc4020331248@nixpkgs.nixlore.dev>
In-Reply-To: <563696.patch.d4fbf11754ea@nixpkgs.nixlore.dev>
References: <563696@nixpkgs.nixlore.dev> <563696.patch.d4fbf11754ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563696#discussion_r4020331248
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchrunx/default.nix b/pkgs/development/python-modules/torchrunx/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    # RuntimeError: Could not detect "srun", are you indeed on a slurm cluster?
> +    "test_submitit"
> +    #  RuntimeError: workers_per_host="gpu", but no GPUs detected on: ['localhost'].
> +    "test_distributed_train"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +

```suggestion
```
