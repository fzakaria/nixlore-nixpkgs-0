From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherlock: 0.16.0-unstable-2026-05-09 -> 0.16.2
Date: Wed, 09 Sep 2026 14:31:30 +0000
Message-ID: <561623.c5603581990@nixpkgs.nixlore.dev>
In-Reply-To: <561623@nixpkgs.nixlore.dev>
References: <561623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561623#issuecomment-5603581990
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`07e0eb6`](https://github.com/Defelo/nixpkgs-review-gha/commit/07e0eb6c90413a67075ba425b609066fb7c5cc55))

Command: `nixpkgs-review pr 561623`
Commit: [`e70d3416758d91dac68fbeafa29a8a4fe5915554`](https://github.com/NixOS/nixpkgs/commit/e70d3416758d91dac68fbeafa29a8a4fe5915554) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e70d3416758d91dac68fbeafa29a8a4fe5915554..pull/561623/head))
Merge: [`8bfa77496baf969001bf7f48b9f763e9366fb8fa`](https://github.com/NixOS/nixpkgs/commit/8bfa77496baf969001bf7f48b9f763e9366fb8fa)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/34363507286/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/j5974ap3ij5zxwf0jvq4xpqha8hsjgbw-sherlock-0.16.2-dist \
  /nix/store/z7jilkbcrh6pp1c3vvfp0ir1b5z6ahmj-sherlock-0.16.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9bxnp2ywh6k8i162bbw5v86983ivssg3-sherlock-0.16.2 \
  /nix/store/6r8q2k0inhn77m190n816q67cic6z9c1-sherlock-0.16.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/yy1a43hypw8iimvjw8m3h7x6mcplawpy-sherlock-0.16.2 \
  /nix/store/snb9zqh4s267hmijnn57lbr1zii1nq7n-sherlock-0.16.2-dist
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- sherlock

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- sherlock

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- sherlock
