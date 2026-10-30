From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taplo: use native-tls to trust the system CA store
Date: Fri, 30 Oct 2026 15:05:38 +0000
Message-ID: <576569.c6525997461@nixpkgs.nixlore.dev>
In-Reply-To: <576569@nixpkgs.nixlore.dev>
References: <576569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576569#issuecomment-6525997461
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6212f83`](https://github.com/Defelo/nixpkgs-review-gha/commit/6212f835e1fb85f049f2002315356c5bc33fc756))

Command: `nixpkgs-review pr 576569 --tests --skip-package servo`
Commit: [`05df0b283b4941b630b613a06891596ed96a45bc`](https://github.com/NixOS/nixpkgs/commit/05df0b283b4941b630b613a06891596ed96a45bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/05df0b283b4941b630b613a06891596ed96a45bc..pull/576569/head))
Merge: [`4dcf2ed5c2513ad8da7c8f2b559818222088d92d`](https://github.com/NixOS/nixpkgs/commit/4dcf2ed5c2513ad8da7c8f2b559818222088d92d)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/41075946933/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pk6anj21qxcsd84vn862114h6pz12836-taplo-toml-test \
  /nix/store/rdqc563jfd2ypjv7ir83s9cdw263zahf-taplo-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2ywnlymqa8i2xmn9hli308m4yhrrq5ay-taplo-toml-test \
  /nix/store/dai9sy3ipvicw8ysgqv2mfb21w8b3h64-taplo-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/17yxgj7dj7iyd3s07n5f62bdm84khy8i-taplo-0.10.0 \
  /nix/store/pzn85djl2n893ij3pj809mxgizxiyzwr-taplo-toml-test
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- taplo.tests.toml-test
:white_check_mark: 1 package built:

- taplo

---
### `aarch64-linux`
:white_check_mark: 1 test built:

- taplo.tests.toml-test
:white_check_mark: 1 package built:

- taplo

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 test built:

- taplo.tests.toml-test
:white_check_mark: 1 package built:

- taplo
