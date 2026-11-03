From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.raylib: 6.0.1.0 -> 6.2.0.0
Date: Tue, 03 Nov 2026 06:13:31 +0000
Message-ID: <582269.c6596831249@nixpkgs.nixlore.dev>
In-Reply-To: <582269@nixpkgs.nixlore.dev>
References: <582269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582269#issuecomment-6596831249
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582269`
Commit: [`8c94995856e1e5eb8dc72b85328694d0c243f478`](https://github.com/NixOS/nixpkgs/commit/8c94995856e1e5eb8dc72b85328694d0c243f478) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8c94995856e1e5eb8dc72b85328694d0c243f478..pull/582269/head))
Merge: [`0517db5bb7640dc893aa4b6221bad02bd4fa04c5`](https://github.com/NixOS/nixpkgs/commit/0517db5bb7640dc893aa4b6221bad02bd4fa04c5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41587027378/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4jfmf86dyyw2saam7s79rs0i1vk0nfxi-python3.13-raylib-6.2.0.0 \
  /nix/store/afy9k8myyagxkgw1m28p1j2mvfwrki74-python3.14-raylib-6.2.0.0-dist \
  /nix/store/ydchpysfz438481b58vfq873dsr7k6yj-python3.13-raylib-6.2.0.0-dist \
  /nix/store/jyjchq74x1v9pkwp3hsym4srq4l9assy-python3.14-raylib-6.2.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z204qdd4428hrgkyv37fnglrmf714qi2-python3.14-raylib-6.2.0.0-dist \
  /nix/store/6hcig9mqr3f0yhbfzd0fcdr5zqp2hvxd-python3.13-raylib-6.2.0.0 \
  /nix/store/jrknnc3x6ygn90l9wkrnrlx7bvrfc92j-python3.14-raylib-6.2.0.0 \
  /nix/store/72nf5wzcf8jwz28407czxxx5r4fykdjg-python3.13-raylib-6.2.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.raylib
- python313Packages.raylib

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.raylib
- python313Packages.raylib

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.raylib
- python314Packages.raylib
