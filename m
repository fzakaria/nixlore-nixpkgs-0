From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subfinder: 2.16.0 -> 2.17.0
Date: Fri, 09 Oct 2026 05:32:11 +0000
Message-ID: <571997.c6074953774@nixpkgs.nixlore.dev>
In-Reply-To: <571997@nixpkgs.nixlore.dev>
References: <571997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571997#issuecomment-6074953774
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8d5c5bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/8d5c5bd327a182770c4c97f91d7e5c36455803d4))

Command: `nixpkgs-review pr 571997`
Commit: [`908572f10dd3f2a6cd958ed5e05275fc7e560bba`](https://github.com/NixOS/nixpkgs/commit/908572f10dd3f2a6cd958ed5e05275fc7e560bba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/908572f10dd3f2a6cd958ed5e05275fc7e560bba..pull/571997/head))
Merge: [`8ca0423d925acfa74d2d3cc0680caa9884251bae`](https://github.com/NixOS/nixpkgs/commit/8ca0423d925acfa74d2d3cc0680caa9884251bae)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/37888598569/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/ksn8z46ksysh015b42vjca6b9z0w1z7v-subfinder-2.17.0 \
  /nix/store/bffmlf4mp47zjqvlaag8mzlawclp3278-easyeasm-1.0.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/gxqnyrm649fd37prpz4n8l2rlki4vqvg-subfinder-2.17.0 \
  /nix/store/ms2xs1x184rpp856ci57mhda0pz085hh-easyeasm-1.0.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/44x79mfqn5baxkz4pfcq0zi7p1qa8142-easyeasm-1.0.6 \
  /nix/store/j1xg3nj8si5w04qyr1vs4z24n59w884i-subfinder-2.17.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- subfinder
- easyeasm

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- easyeasm
- subfinder

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- easyeasm
- subfinder
