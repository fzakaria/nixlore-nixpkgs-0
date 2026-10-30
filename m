From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.140.06880 -> 1.143.17183
Date: Fri, 30 Oct 2026 10:37:37 +0000
Message-ID: <579249.c6520668381@nixpkgs.nixlore.dev>
In-Reply-To: <579249@nixpkgs.nixlore.dev>
References: <579249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579249#issuecomment-6520668381
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579249`
Commit: [`ff9926a3d9a685230bac2b7d2d3a29288ac19e39`](https://github.com/NixOS/nixpkgs/commit/ff9926a3d9a685230bac2b7d2d3a29288ac19e39) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff9926a3d9a685230bac2b7d2d3a29288ac19e39..pull/579249/head))
Merge: [`668fc4c216ac3aaa0385198843cf73fdd85c4c62`](https://github.com/NixOS/nixpkgs/commit/668fc4c216ac3aaa0385198843cf73fdd85c4c62)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41040752117/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ds0ajcfr4ns204xrvpv3b2vpq5ik1xk4-vscodium-1.143.17183 \
  /nix/store/nklqrl99mlxcc2gz55d2rynab0qkvv35-vscode-langservers-extracted-1.143.17183 \
  /nix/store/nkfi474l45v4sy534qzwcv8vc37y6swd-codium-1.143.17183
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/harx31qgzbfwlcvxfk87996vninz87by-vscodium-1.143.17183 \
  /nix/store/dx471104i73xplyxc09vxkjgnipav37f-codium-1.143.17183 \
  /nix/store/r62n19apkysxyz64zk6r2p745jfisxjc-vscode-langservers-extracted-1.143.17183
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vvsz4brbkm23mhylnh0wyc55fnxlxrr4-vscode-langservers-extracted-1.143.17183 \
  /nix/store/msvhxbng1n1hrdikwgb50gkp9rf2qf8b-vscodium-1.143.17183
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- vscode-langservers-extracted
- vscodium
- vscodium-fhs

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- vscode-langservers-extracted
- vscodium
- vscodium-fhs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- vscode-langservers-extracted
- vscodium
