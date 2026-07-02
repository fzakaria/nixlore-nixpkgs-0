From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.symbolic: 13.3.1 -> 13.7.0
Date: Thu, 02 Jul 2026 14:58:07 +0000
Message-ID: <537653.c4867143525@nixpkgs.nixlore.dev>
In-Reply-To: <537653@nixpkgs.nixlore.dev>
References: <537653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537653#issuecomment-4867143525
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fd75f0e`](https://github.com/Defelo/nixpkgs-review-gha/commit/fd75f0e6d24d9e26e2a7b8b85392e22385d46fab))

Command: `nixpkgs-review pr 537653 -a nixosTests.glitchtip`
Commit: [`e952e0525c06d8a387b44318275eb6e0be44b581`](https://github.com/NixOS/nixpkgs/commit/e952e0525c06d8a387b44318275eb6e0be44b581) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e952e0525c06d8a387b44318275eb6e0be44b581..pull/537653/head))
Merge: [`66ba1818512178250ef190684a0e82f051c43a17`](https://github.com/NixOS/nixpkgs/commit/66ba1818512178250ef190684a0e82f051c43a17)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/28598853074/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4qjqkrq1kznmrbmlda0hqh1pjvrvqd4b-python3.13-symbolic-13.7.0 \
  /nix/store/53igzjagjg6lr7npwh06b6r0ar55gj2g-vm-test-run-glitchtip \
  /nix/store/9hhlp1icaib5v58lz4wqbn8pvds185gs-python3.14-symbolic-13.7.0 \
  /nix/store/2nabi30xnk82c3vkw7k6zlmwbzzd4xgf-python3.14-symbolic-13.7.0-dist \
  /nix/store/hpvf79zh32l0ffjqxy37fk8km34nh3r5-blint-3.0.5-dist \
  /nix/store/sljw8mb2lw8ffmwmj4dracavxls9bxzx-blint-3.0.5 \
  /nix/store/njis12flz3gany0xja7jlyxixclg3mzw-glitchtip-6.2.0 \
  /nix/store/w5qy7i15bv10lgx8c1mi3dbj03947zsr-python3.13-symbolic-13.7.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v21afph810a0736j64xrszp9xqi30n61-python3.14-symbolic-13.7.0 \
  /nix/store/s7gg8wrikmlc6nngp21wwxwbfawslhd5-glitchtip-6.2.0 \
  /nix/store/5802jc224m47nf0qs93g5kp1f0y65jgk-blint-3.0.5-dist \
  /nix/store/4lkqrm456vkjbdk33k5j2sz63fxx5kr5-python3.14-symbolic-13.7.0-dist \
  /nix/store/0fna4xn8yj96whkfd0md5baml3grpgk4-python3.13-symbolic-13.7.0 \
  /nix/store/r640nvm2hw58v5mw9xg68pmggz5nk25c-blint-3.0.5 \
  /nix/store/b0yc2n6iv714fnn8q52pd1cngpivlrca-python3.13-symbolic-13.7.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9imdilpr7prv1m0hhs14ikzg0k5p1viq-python3.14-symbolic-13.7.0 \
  /nix/store/75pcwby72w98m80h7ay6cp7n3xic8x5q-blint-3.0.5 \
  /nix/store/8phq7xvlb32zc5hhcs23gz7sscgxni6k-python3.13-symbolic-13.7.0-dist \
  /nix/store/0sigsa86fji569mkirl0bmw3l0h0jgiv-python3.14-symbolic-13.7.0-dist \
  /nix/store/js9isxwb518145p5glmv8jllmycvqlq8-blint-3.0.5-dist \
  /nix/store/1gj1hn41rn801ysv245556f624m59s3a-python3.13-symbolic-13.7.0
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- nixosTests.glitchtip
:white_check_mark: 4 packages built:

- blint
- glitchtip
- python313Packages.symbolic
- python314Packages.symbolic

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- blint
- glitchtip
- python313Packages.symbolic
- python314Packages.symbolic
:grey_question: 1 package not supported on this runner:

- nixosTests.glitchtip

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- blint
- python313Packages.symbolic
- python314Packages.symbolic
:grey_question: 1 package not supported on this runner:

- nixosTests.glitchtip
