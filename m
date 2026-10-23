From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [26.05] radicle-httpd: 0.28.0 -> 0.30.0; radicle-explorer: 0-unstable-2026-08-28 -> 0-unstable-2026-10-23
Date: Fri, 23 Oct 2026 14:00:17 +0000
Message-ID: <577860.c6366644043@nixpkgs.nixlore.dev>
In-Reply-To: <577860@nixpkgs.nixlore.dev>
References: <577860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577860#issuecomment-6366644043
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`378ad17`](https://github.com/Defelo/nixpkgs-review-gha/commit/378ad1712f446612811cfc50993139ee5c9bf10e))

Command: `nixpkgs-review pr 577860 --tests`
Commit: [`be070aedfd669bcac1cee3a388f0bf190bb97afa`](https://github.com/NixOS/nixpkgs/commit/be070aedfd669bcac1cee3a388f0bf190bb97afa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be070aedfd669bcac1cee3a388f0bf190bb97afa..pull/577860/head))
Merge: [`f63a7b66a64526066d460062589951af3dd519f5`](https://github.com/NixOS/nixpkgs/commit/f63a7b66a64526066d460062589951af3dd519f5)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/39961665663/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cl3dxq0za3pj8960h3j2xlh5vlyjbxm7-radicle-explorer-0-unstable-2026-10-23 \
  /nix/store/y9cif2spjrcb53c2xwzqf67h4siciyzs-vm-test-run-radicle \
  /nix/store/39sqhgck5acyv9dnw7j7byhj7l3wid9v-radicle-httpd-0.30.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kz074jk1vvp8l5p9gycqrzcvij4snb4s-radicle-explorer-0-unstable-2026-10-23 \
  /nix/store/kb9c38mrcd3k30nhg68lwif87dw7yw2v-radicle-httpd-0.30.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/f735vk4m3xjx2854sl6gr6rx85dlqwxp-radicle-explorer-0-unstable-2026-10-23 \
  /nix/store/279wbdf4m5nb122w26n6vxhcrnk56v7z-radicle-httpd-0.30.0
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- radicle-httpd.tests.radicle
:white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd
:grey_question: 1 package not supported on this runner:

- radicle-httpd.tests.radicle

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd
:grey_question: 1 package not supported on this runner:

- radicle-httpd.tests.radicle
