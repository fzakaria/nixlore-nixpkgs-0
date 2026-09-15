From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torchrunx: init at 0.4.0, python3Packages.rsl-rl-lib: init at 5.4.2, python3Packages.mujoco-warp: init at 3.13.0, python3Packages.mjviser: init at 0.0.14, mujoco: install plugins
Date: Tue, 15 Sep 2026 21:21:59 +0000
Message-ID: <563696.rc4020333161@nixpkgs.nixlore.dev>
In-Reply-To: <563696.patch.cc1723146559@nixpkgs.nixlore.dev>
References: <563696@nixpkgs.nixlore.dev> <563696.patch.cc1723146559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563696#discussion_r4020333161
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mujoco-warp/default.nix b/pkgs/development/python-modules/mujoco-warp/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  disabledTestPaths = [
> +    # XML Error: plugin mujoco.sdf.nut not found
> +    "mujoco_warp/_src/collision_driver_test.py"
> +    "mujoco_warp/_src/io_test.py"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +

```suggestion
```
