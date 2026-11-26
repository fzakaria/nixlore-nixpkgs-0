From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-index-llms-ollama: 0.11.0 -> 0.12.0
Date: Thu, 26 Nov 2026 04:00:40 +0000
Message-ID: <593062.c7182214875@nixpkgs.nixlore.dev>
In-Reply-To: <593062@nixpkgs.nixlore.dev>
References: <593062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593062#issuecomment-7182214875
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593062`
Commit: [`45d90cc3139323707c008dccb1c9a74e44e9e3b1`](https://github.com/NixOS/nixpkgs/commit/45d90cc3139323707c008dccb1c9a74e44e9e3b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45d90cc3139323707c008dccb1c9a74e44e9e3b1..pull/593062/head))
Merge: [`30c3284459d6f79fc61d558753b749b3081d96a6`](https://github.com/NixOS/nixpkgs/commit/30c3284459d6f79fc61d558753b749b3081d96a6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45743932450/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3wcmyiw6f9n16446z2d9igbv6bkp45fw-python3.14-llama-index-llms-ollama-0.12.0 \
  /nix/store/xlv8yyd7j3j4d8dx4w9ifmymsfjncazl-python3.14-llama-index-llms-ollama-0.12.0-dist \
  /nix/store/c8p1n6w59qqf3vy2awmik5mkcwzfi6ii-paperless-ngx-3.5.1 \
  /nix/store/gish42c0qf3c0z2jms6a4b3pqlzgcasc-paperless-ngx-3.5.1-dist \
  /nix/store/6m45rv3jjf2yhmmx9c7wsjrp52zrz2jq-python3.13-llama-index-llms-ollama-0.12.0-dist \
  /nix/store/1gdw05dkg1mahg493d3q6b9gif7cx6xk-python3.13-llama-index-llms-ollama-0.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ci0x26q17zv65090gfdhxzv3mfmapl2p-python3.14-llama-index-llms-ollama-0.12.0-dist \
  /nix/store/cklidz3vwfc67c9jdpgwh7njx30vzkhf-python3.14-llama-index-llms-ollama-0.12.0 \
  /nix/store/gnwzcapssbxahzwz6cczc2j9xhalrs7r-paperless-ngx-3.5.1-dist \
  /nix/store/3bz9fdhd1n5s2s4gddw34f25km4p69ng-python3.13-llama-index-llms-ollama-0.12.0-dist \
  /nix/store/3niml7h61r32hq1g0hlyp15fjkkpncng-python3.13-llama-index-llms-ollama-0.12.0 \
  /nix/store/mzpvhsqlp77p3nbzhva0xxhf31za5787-paperless-ngx-3.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fiijiamcg705pv4bmxyd5771ls40fkg8-paperless-ngx-3.5.1 \
  /nix/store/3d5y9scknf94a3kx04zlqqv04izl9hbf-paperless-ngx-3.5.1-dist \
  /nix/store/crcqblznbda5zi1yn5aammz0a51jm5mb-python3.13-llama-index-llms-ollama-0.12.0-dist \
  /nix/store/11bykgx1q1wzh3b9rsf1cs2c8a8cqbc8-python3.13-llama-index-llms-ollama-0.12.0 \
  /nix/store/cx7f4n22g9gqxf306hjr63cvdyfqd77f-python3.14-llama-index-llms-ollama-0.12.0-dist \
  /nix/store/8k6yal8jvnm26jklsc9akmywdf0312yy-python3.14-llama-index-llms-ollama-0.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-ollama
- paperless-ngx

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-ollama
- paperless-ngx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- paperless-ngx
- python313Packages.llama-index-llms-ollama
- python314Packages.llama-index-llms-ollama
