From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-dbml: 0.1.0 -> 1.0.0
Date: Fri, 09 Oct 2026 11:19:43 +0000
Message-ID: <568753.c6079833186@nixpkgs.nixlore.dev>
In-Reply-To: <568753@nixpkgs.nixlore.dev>
References: <568753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568753#issuecomment-6079833186
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8d5c5bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/8d5c5bd327a182770c4c97f91d7e5c36455803d4))

Command: `nixpkgs-review pr 568753`
Commit: [`7d1b761f07c5b8d40657fbb6bf55a2f801a48b16`](https://github.com/NixOS/nixpkgs/commit/7d1b761f07c5b8d40657fbb6bf55a2f801a48b16) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d1b761f07c5b8d40657fbb6bf55a2f801a48b16..pull/568753/head))
Merge: [`ac3456d776c54d890f912a3a8a32b87ad84b7876`](https://github.com/NixOS/nixpkgs/commit/ac3456d776c54d890f912a3a8a32b87ad84b7876)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/37921457036/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/nwivfp9xw3mcaik90vr3rv6llp0xds2y-python3.13-tree-sitter-dbml-1.0.0 \
  /nix/store/awaw6d8g5xcwn5rbpp6x904lzpmlirdy-python3.13-tree-sitter-dbml-1.0.0-dist \
  /nix/store/y2dck0g6scxyy10h5bjmf7c6dc50x09g-evil-helix-20250915 \
  /nix/store/6y8b8yv3n87kpzpnla93ap02lx4adrzj-helix-25.07.1 \
  /nix/store/ra7mc6xjm8wlvlzgiqjrd5n4x8qj3hvg-python3.14-tree-sitter-dbml-1.0.0-dist \
  /nix/store/sbbi03xdl3i2x7hdrlqxa868ljwkb6qs-steelix-0-unstable-2026-09-26 \
  /nix/store/8bbsv89y59qhpp6jp0032bgv4s6wgf4s-tree-sitter-dbml-1.0.0 \
  /nix/store/xnj5w6v5bylgxb32s4xdkkqyrbr3x1j0-diffsitter-0.8.4 \
  /nix/store/6k4k7hzazh00rvj7c56jdvnp1pngy4jx-python3.14-tree-sitter-dbml-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/2kbnzw7glzx7gvd6xlnl3z2h8n4vdxq4-python3.13-tree-sitter-dbml-1.0.0-dist \
  /nix/store/c7d9cy8yx799wsjfp0ahgx427vd4d5p5-tree-sitter-dbml-1.0.0 \
  /nix/store/a46p4s6cpcdb77fljmpn4wv8rfbnywrq-steelix-0-unstable-2026-09-26 \
  /nix/store/3r5iw6v0apyfy7srp66rrk4qr2jb87an-python3.14-tree-sitter-dbml-1.0.0 \
  /nix/store/y3hzyh507lif7jf05imn8mb07r0f0xj3-diffsitter-0.8.4 \
  /nix/store/n1pllxnrkqpwxvvz20nfmk9hj4b4pxj2-evil-helix-20250915 \
  /nix/store/wdz2l9gdqabrya044ch1lc0h40fgj0yh-python3.13-tree-sitter-dbml-1.0.0 \
  /nix/store/dh56qk2rks8q7qcwqf2rjgx826vnj5n0-helix-25.07.1 \
  /nix/store/1r9d76gmkmhsgym1l41gh85rxvgzzdmy-python3.14-tree-sitter-dbml-1.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/ivnwxg40bk4z0j7j6xqzsn9w906iaq78-tree-sitter-dbml-1.0.0 \
  /nix/store/kipxckjc8hxzipwwg7fzcvzshbxdv1jx-python3.13-tree-sitter-dbml-1.0.0-dist \
  /nix/store/3bwz16b340q0dms8n22f0cw1519hfjhr-helix-25.07.1 \
  /nix/store/5ngkhzj692c6n9fm2x1zkb6l76rgfjrr-python3.13-tree-sitter-dbml-1.0.0 \
  /nix/store/lna34n40lzr369sigbf32qdvnsfzhw4r-steelix-0-unstable-2026-09-26 \
  /nix/store/n4xclhyr3anbylm4j0vqkn67f4bm605h-evil-helix-20250915 \
  /nix/store/s0056wh7xvvsibcbalxalwryx6h77v02-diffsitter-0.8.4 \
  /nix/store/ml418q3hmhigw9w02dpwp7nkc7986i24-python3.14-tree-sitter-dbml-1.0.0-dist \
  /nix/store/jfzfwj3ff96q3l8vmwggcwql1z94nylf-python3.14-tree-sitter-dbml-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- steelix
- tree-sitter-grammars.tree-sitter-dbml
- python313Packages.tree-sitter-grammars.tree-sitter-dbml
- python314Packages.tree-sitter-grammars.tree-sitter-dbml

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-dbml
- python313Packages.tree-sitter-grammars.tree-sitter-dbml
- python314Packages.tree-sitter-grammars.tree-sitter-dbml

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-dbml
- python314Packages.tree-sitter-grammars.tree-sitter-dbml
- steelix
- tree-sitter-grammars.tree-sitter-dbml
