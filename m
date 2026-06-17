From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tencentcloud-sdk-python: 3.1.116 -> 3.1.117
Date: Wed, 17 Jun 2026 14:22:47 +0000
Message-ID: <532632.c4731396004@nixpkgs.nixlore.dev>
In-Reply-To: <532632@nixpkgs.nixlore.dev>
References: <532632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532632#issuecomment-4731396004
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ff36915`](https://github.com/Defelo/nixpkgs-review-gha/commit/ff36915f1e28da0b665acd3c3c5cc93c6bcb12c1))

Command: `nixpkgs-review pr 532632`
Commit: [`b229bca72e6d5d381aa15a3dd4d958c535ac7398`](https://github.com/NixOS/nixpkgs/commit/b229bca72e6d5d381aa15a3dd4d958c535ac7398) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b229bca72e6d5d381aa15a3dd4d958c535ac7398..pull/532632/head))
Merge: [`ebf7ab97637a3801d3b181fde52a9daa71e60c3e`](https://github.com/NixOS/nixpkgs/commit/ebf7ab97637a3801d3b181fde52a9daa71e60c3e)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27694630866/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/822nr6q8kzhy9kxsakrsnz80ffk0bn6h-python3.14-tencentcloud-sdk-python-3.1.117-dist \
  /nix/store/wzhw9r0afqbpkh4x9fricv93gq2fqnsw-python3.13-tencentcloud-sdk-python-3.1.117 \
  /nix/store/y7giphid4v962ni62f5y87d7jasr055x-python3.13-tencentcloud-sdk-python-3.1.117-dist \
  /nix/store/dgv2b8qvkkd7n7v0zqq8fj6g54gg05z7-python3.14-tencentcloud-sdk-python-3.1.117
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/q4lbcdqrcmvfwwvghsr6gb6xf8m1vb54-python3.14-tencentcloud-sdk-python-3.1.117 \
  /nix/store/0ssik0yzpn8hknmymdkm0fgsjrvb86dz-python3.13-tencentcloud-sdk-python-3.1.117 \
  /nix/store/0g7mn11wa178s6yxdp8ndykbg0x1xzr6-python3.14-tencentcloud-sdk-python-3.1.117-dist \
  /nix/store/rgsgqim0mwi7h0jm7d22mxms12iyk25w-python3.13-tencentcloud-sdk-python-3.1.117-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/iwn1x4vs4wwjkx80n1scgr5nkqqq2rvz-python3.14-tencentcloud-sdk-python-3.1.117 \
  /nix/store/fpspgdljqmfsl9406zilf83r4jqvkrk1-python3.13-tencentcloud-sdk-python-3.1.117-dist \
  /nix/store/qjlhj9xvgzj6sk0h0wqx7ybvrrxxl24a-python3.13-tencentcloud-sdk-python-3.1.117 \
  /nix/store/981v4mpv21qyi8ls8q1rzilf56651a1y-python3.14-tencentcloud-sdk-python-3.1.117-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/g4lj4h7kinzcl1halzsx7vaiqifc8wrg-python3.14-tencentcloud-sdk-python-3.1.117-dist \
  /nix/store/3pf0qb5bf98abylm67sjcapmlqd3n667-python3.13-tencentcloud-sdk-python-3.1.117-dist \
  /nix/store/q98z0sl3kjpbkx343h4pv5c2pd0kz5q1-python3.13-tencentcloud-sdk-python-3.1.117 \
  /nix/store/lfiaw01vnqqqsdx0lrwy3rh81d1ab89a-python3.14-tencentcloud-sdk-python-3.1.117
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- python313Packages.tencentcloud-sdk-python
- python314Packages.tencentcloud-sdk-python

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- python313Packages.tencentcloud-sdk-python
- python314Packages.tencentcloud-sdk-python

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.tencentcloud-sdk-python
- python314Packages.tencentcloud-sdk-python

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.tencentcloud-sdk-python
- python314Packages.tencentcloud-sdk-python
