From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] age: 1.2.1 -> 1.3.1, modernize
Date: Sun, 28 Dec 2025 14:58:41 +0000
Message-ID: <474814.c3694806956@nixpkgs.nixlore.dev>
In-Reply-To: <474814@nixpkgs.nixlore.dev>
References: <474814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474814#issuecomment-3694806956
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474814`
Commit: [`258e4c562548973a2b3e775a0cd5c20a216fd2d3`](https://github.com/NixOS/nixpkgs/commit/258e4c562548973a2b3e775a0cd5c20a216fd2d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/258e4c562548973a2b3e775a0cd5c20a216fd2d3..pull/474814/head))
Merge: [`12ad82a42a44ec4f7685fab295b2d05c321e7bd0`](https://github.com/NixOS/nixpkgs/commit/12ad82a42a44ec4f7685fab295b2d05c321e7bd0)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20555317917

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474814-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5px5b98mscdfsx38l36npqnrbnvl3qfg-age-plugin-tpm-0.3.0 \
  /nix/store/gfhaq5i988i11cjy51hhrc8lb0nw2x06-age-1.3.1 \
  /nix/store/31v0gfc56br4g2n35p6jgnilh475bcrf-passage-1.7.4a2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474814-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0238mshjgll1sldj4vk95642xh3dcrvq-age-1.3.1 \
  /nix/store/5pygfzjv9z5ws42knh15xjnv7y95rjz3-age-plugin-tpm-0.3.0 \
  /nix/store/n7hvmjar3m46qd72hawryw7v91cqrg6q-passage-1.7.4a2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474814-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3ak13mc2kixbpmwwyf049wmhj82l7axx-age-plugin-tpm-0.3.0 \
  /nix/store/fb5wh4r5jx122acnibpwxxzfhnk0wc73-age-1.3.1 \
  /nix/store/k3x1kcn4dasq0zqrkaz9ma2q91l634gy-passage-1.7.4a2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474814-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r6i1wwh3isx75bm50hy77j25h9hvx2z0-age-1.3.1 \
  /nix/store/mq3dgrf4jm80wj9v9smxpa4dr47j9lac-age-plugin-tpm-0.3.0 \
  /nix/store/wqhqy5s0h5z9as6yfzi0mzap82kfaj1j-passage-1.7.4a2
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
