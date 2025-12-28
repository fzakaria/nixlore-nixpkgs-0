From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] age: 1.2.1 -> 1.3.1, modernize
Date: Sun, 28 Dec 2025 12:44:16 +0000
Message-ID: <474666.c3694719942@nixpkgs.nixlore.dev>
In-Reply-To: <474666@nixpkgs.nixlore.dev>
References: <474666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474666#issuecomment-3694719942
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474666`
Commit: [`d3d6406638bab53bf5d1f4c3a432798365a44b64`](https://github.com/NixOS/nixpkgs/commit/d3d6406638bab53bf5d1f4c3a432798365a44b64) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d3d6406638bab53bf5d1f4c3a432798365a44b64..pull/474666/head))
Merge: [`90d7a2e358aa042eea6e7aae1b872748a4d27fd9`](https://github.com/NixOS/nixpkgs/commit/90d7a2e358aa042eea6e7aae1b872748a4d27fd9)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20553755549

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474666-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0yyyyhg06vvh5hf7myds1kx57yfhb2p0-age-plugin-tpm-0.3.0 \
  /nix/store/w2v8djxbzd673lixvi7crvgvgws3v76v-age-1.3.1 \
  /nix/store/fy91bslr3597d0r4rkppyf9bvy3h6a86-passage-1.7.4a2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474666-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n05awjj65865halanavnj0rsirpx0xhl-age-1.3.1 \
  /nix/store/bd98kf9rrddk30l7ic71x0xh6bn8fz02-age-plugin-tpm-0.3.0 \
  /nix/store/xvfqhf0p28ql30wdf9zsas9x58259vb6-passage-1.7.4a2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474666-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3zmdj2yrn8n4r5qvr9f9cccvgbccd9iz-age-plugin-tpm-0.3.0 \
  /nix/store/bzwda54xyq9l4985mvab256f9cqvn6kw-age-1.3.1 \
  /nix/store/ldyj887vkry34cbadg3adcz2q37whdm3-passage-1.7.4a2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474666-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/aw4hr1axdgp4iq3dr9k4bsh18xzpc5zh-age-1.3.1 \
  /nix/store/a576k9wzkrgrgp2qxd7mrrbi4grpc1nx-age-plugin-tpm-0.3.0 \
  /nix/store/30y7cdfs3jlxgw6vj447k8lrchbz1wpw-passage-1.7.4a2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- age
- age-plugin-tpm
- passage

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- age
- age-plugin-tpm
- passage

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- age
- age-plugin-tpm
- passage

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- age
- age-plugin-tpm
- passage
