From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vina: change 'format = "pyproject"' to 'pyproject = true'
Date: Wed, 14 Jan 2026 00:23:45 +0000
Message-ID: <479856.c3747129344@nixpkgs.nixlore.dev>
In-Reply-To: <479856@nixpkgs.nixlore.dev>
References: <479856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479856#issuecomment-3747129344
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479856`
Commit: [`58363f061cd223239971483979072aa1bf72a1bd`](https://github.com/NixOS/nixpkgs/commit/58363f061cd223239971483979072aa1bf72a1bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/58363f061cd223239971483979072aa1bf72a1bd..pull/479856/head))
Merge: [`661f817fbb7a60c2f6b1d8682cf55b2ad3221ed5`](https://github.com/NixOS/nixpkgs/commit/661f817fbb7a60c2f6b1d8682cf55b2ad3221ed5)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20977351039

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479856-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3k98qavl4xzh7kmkbgm3n5cq1m6z2vw4-python3.13-autodock-vina-1.2.7 \
  /nix/store/xlpl9j7wfcx2vpdsla1g1qgxip88m8vw-python3.13-autodock-vina-1.2.7-dist \
  /nix/store/203w47z4gba83viwva0rn59gd0gbl7ka-python3.14-autodock-vina-1.2.7 \
  /nix/store/5mvs41jk4c8i1lxkkrf7mxw4xf0m1h00-python3.14-autodock-vina-1.2.7-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479856-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lg35kk7kl3panl7g3fdb426pmqifmr2l-python3.13-autodock-vina-1.2.7 \
  /nix/store/d2h5f838l7zml8zwhqb67mivpv8ri24h-python3.13-autodock-vina-1.2.7-dist \
  /nix/store/nszgddpf8y3g75xj9h2rg91ra151flm2-python3.14-autodock-vina-1.2.7 \
  /nix/store/pzfx40zmwm5fgzfkibcd1ywm80nv3nh3-python3.14-autodock-vina-1.2.7-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479856-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7qcslkjxc049yb39zy5jvawrizn1ir68-python3.13-autodock-vina-1.2.7 \
  /nix/store/ad9zajc2yw8ja23n0fn04gpcbkvr3xd7-python3.13-autodock-vina-1.2.7-dist \
  /nix/store/j718s5h3i360fqf0y3nqfs4rspyffwh4-python3.14-autodock-vina-1.2.7 \
  /nix/store/rz9aa76lg7sk1k5jpcb9pdmxfhjw7z62-python3.14-autodock-vina-1.2.7-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479856-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9760w1ylwaqn44n9z74zw0j6g3d25020-python3.13-autodock-vina-1.2.7 \
  /nix/store/hp23vdm6mm7sl8ar6qrxrqy2cyjzfbx0-python3.13-autodock-vina-1.2.7-dist \
  /nix/store/vs7bkdc9gj3xbp6dbn1p4x6qz8dy0g7k-python3.14-autodock-vina-1.2.7 \
  /nix/store/5rpwkyd7l3nrix8j51ji8zqpk7vin7vn-python3.14-autodock-vina-1.2.7-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.vina
- python313Packages.vina.dist
- python314Packages.vina
- python314Packages.vina.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.vina
- python313Packages.vina.dist
- python314Packages.vina
- python314Packages.vina.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.vina
- python313Packages.vina.dist
- python314Packages.vina
- python314Packages.vina.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.vina
- python313Packages.vina.dist
- python314Packages.vina
- python314Packages.vina.dist
