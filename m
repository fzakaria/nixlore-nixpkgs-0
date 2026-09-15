From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torchrunx: init at 0.4.0, python3Packages.rsl-rl-lib: init at 5.4.2, python3Packages.mujoco-warp: init at 3.13.0, python3Packages.mjviser: init at 0.0.14, mujoco: install plugins
Date: Tue, 15 Sep 2026 21:21:30 +0000
Message-ID: <563696.rc4020329045@nixpkgs.nixlore.dev>
In-Reply-To: <563696.patch.78dd42f03429@nixpkgs.nixlore.dev>
References: <563696@nixpkgs.nixlore.dev> <563696.patch.78dd42f03429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563696#discussion_r4020329045
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rsl-rl-lib/default.nix b/pkgs/development/python-modules/rsl-rl-lib/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  pythonImportsCheck = [
> +    "rsl_rl"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A fast and simple implementation of learning algorithms for robotics";

```suggestion
    description = "Fast and simple implementation of learning algorithms for robotics";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
