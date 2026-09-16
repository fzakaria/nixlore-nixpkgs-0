From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torchrunx: init at 0.4.0, python3Packages.rsl-rl-lib: init at 5.4.2, python3Packages.mujoco-warp: init at 3.13.0, python3Packages.mjviser: init at 0.0.14, mujoco: install plugins
Date: Wed, 16 Sep 2026 12:05:04 +0000
Message-ID: <563696.rc4025782425@nixpkgs.nixlore.dev>
In-Reply-To: <563696.patch.daca700894bd@nixpkgs.nixlore.dev>
References: <563696@nixpkgs.nixlore.dev> <563696.patch.daca700894bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563696#discussion_r4025782425
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mujoco/package.nix b/pkgs/by-name/mu/mujoco/package.nix
> @@ -108,6 +108,29 @@ stdenv.mkDerivation (finalAttrs: {
>      ./mujoco-system-deps-dont-fetch.patch
>    ];
>  
> +  postPatch = ''

```suggestion
  # <...>
  postPatch = ''
```
Could you add some context about this patch pls?
