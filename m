From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-org-nvim: 0-unstable-2023-06-19 -> 1.3.1-unstable-2023-06-19
Date: Sun, 01 Feb 2026 20:20:36 +0000
Message-ID: <472053.c3831912543@nixpkgs.nixlore.dev>
In-Reply-To: <472053@nixpkgs.nixlore.dev>
References: <472053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472053#issuecomment-3831912543
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472053`
Commit: [`dd65a334ff9d9251b34c45b100b21eb3e8c1abc0`](https://github.com/NixOS/nixpkgs/commit/dd65a334ff9d9251b34c45b100b21eb3e8c1abc0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd65a334ff9d9251b34c45b100b21eb3e8c1abc0..pull/472053/head))
Merge: [`74767cc369128926fcdf6096cfca1b52c5123c57`](https://github.com/NixOS/nixpkgs/commit/74767cc369128926fcdf6096cfca1b52c5123c57)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21569433655

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472053-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0bcy3krxfzw1py2vqla6bcb0bmb360ji-diffsitter-0.8.4 \
  /nix/store/crg8b0nzx3z3npm8bsia1mhv1jgqffjq-python3.13-python-tree-sitter-org-nvim-1.3.1+unstable20230619 \
  /nix/store/00ahyil7hmd8asyghjvpfg3jraqc0qgn-python3.13-python-tree-sitter-org-nvim-1.3.1+unstable20230619-dist \
  /nix/store/0gqkrgymf4xcs6cv77sdmpinsi39rh4b-python3.14-python-tree-sitter-org-nvim-1.3.1+unstable20230619 \
  /nix/store/612ifinrim5vqq0wys2qjgnvxjjsgzcb-python3.14-python-tree-sitter-org-nvim-1.3.1+unstable20230619-dist \
  /nix/store/4mcdjc31r0iy3kf113ca733i8g8nvcb2-tree-sitter-org-nvim-1.3.1-unstable-2023-06-19
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472053-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2raxhxrxibv1q63lbwnbh0qsc2qni141-diffsitter-0.8.4 \
  /nix/store/gyvlh83c53m0r0qd5xy0ipspxqxgkbj0-python3.13-python-tree-sitter-org-nvim-1.3.1+unstable20230619 \
  /nix/store/4a31ipd4kdcg40whqsn9gwcshkhngqhp-python3.13-python-tree-sitter-org-nvim-1.3.1+unstable20230619-dist \
  /nix/store/8bdgqjrilk31g33q5rshl1q9jqkmj8ps-python3.14-python-tree-sitter-org-nvim-1.3.1+unstable20230619 \
  /nix/store/cvfnvn8y20rbdp9rx36nsd8dsf690l64-python3.14-python-tree-sitter-org-nvim-1.3.1+unstable20230619-dist \
  /nix/store/i1k7jnigvndd3rad780jfcqx7knn4lij-tree-sitter-org-nvim-1.3.1-unstable-2023-06-19
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472053-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gj6aaclplk15jilqmm3779djlzv3a7j5-diffsitter-0.8.4 \
  /nix/store/xc7sk26d4vip85s72c0mfmqh8l3j6dz3-python3.13-python-tree-sitter-org-nvim-1.3.1+unstable20230619 \
  /nix/store/j6jv3lkh364gs4908ja4kf707n35nbpy-python3.13-python-tree-sitter-org-nvim-1.3.1+unstable20230619-dist \
  /nix/store/48f5a0g4x2cfm89vz41zra8il3rxjp0m-python3.14-python-tree-sitter-org-nvim-1.3.1+unstable20230619 \
  /nix/store/9r57pzdkfpq321d777728axcgbii9lyz-python3.14-python-tree-sitter-org-nvim-1.3.1+unstable20230619-dist \
  /nix/store/ldfxnr82machvr6rr2mjvbk0fbg8ppg0-tree-sitter-org-nvim-1.3.1-unstable-2023-06-19
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472053-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3l7qakwjf4smqp33zxqpgjaq7w7rarwi-diffsitter-0.8.4 \
  /nix/store/idsmwqfgihs51nz82h3abp081gr3r27d-python3.13-python-tree-sitter-org-nvim-1.3.1+unstable20230619 \
  /nix/store/gpxblj40khqx4hw6d4wq0z9z7zk594qc-python3.13-python-tree-sitter-org-nvim-1.3.1+unstable20230619-dist \
  /nix/store/x62qdj8s9d7scrlgpf4s1w4q5cvh4kjc-python3.14-python-tree-sitter-org-nvim-1.3.1+unstable20230619 \
  /nix/store/8b7lmaigc8jimfmqhkrnns2mr6f3f8yz-python3.14-python-tree-sitter-org-nvim-1.3.1+unstable20230619-dist \
  /nix/store/fzcbac4vr63rcjfgqdsziymfypayrxlq-tree-sitter-org-nvim-1.3.1-unstable-2023-06-19
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-org-nvim
- python313Packages.tree-sitter-grammars.tree-sitter-org-nvim.dist
- python314Packages.tree-sitter-grammars.tree-sitter-org-nvim
- python314Packages.tree-sitter-grammars.tree-sitter-org-nvim.dist
- tree-sitter-grammars.tree-sitter-org-nvim

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-org-nvim
- python313Packages.tree-sitter-grammars.tree-sitter-org-nvim.dist
- python314Packages.tree-sitter-grammars.tree-sitter-org-nvim
- python314Packages.tree-sitter-grammars.tree-sitter-org-nvim.dist
- tree-sitter-grammars.tree-sitter-org-nvim

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-org-nvim
- python313Packages.tree-sitter-grammars.tree-sitter-org-nvim.dist
- python314Packages.tree-sitter-grammars.tree-sitter-org-nvim
- python314Packages.tree-sitter-grammars.tree-sitter-org-nvim.dist
- tree-sitter-grammars.tree-sitter-org-nvim

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-org-nvim
- python313Packages.tree-sitter-grammars.tree-sitter-org-nvim.dist
- python314Packages.tree-sitter-grammars.tree-sitter-org-nvim
- python314Packages.tree-sitter-grammars.tree-sitter-org-nvim.dist
- tree-sitter-grammars.tree-sitter-org-nvim
