From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.showit: migrate to pyproject
Date: Thu, 02 Jul 2026 14:57:37 +0000
Message-ID: <537706.c4867139030@nixpkgs.nixlore.dev>
In-Reply-To: <537706@nixpkgs.nixlore.dev>
References: <537706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537706#issuecomment-4867139030
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 537706`
Commit: [`48c4af4e54127046c7e70306a7240a5a36370b42`](https://github.com/NixOS/nixpkgs/commit/48c4af4e54127046c7e70306a7240a5a36370b42) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/48c4af4e54127046c7e70306a7240a5a36370b42..pull/537706/head))
Merge: [`f6c5831051445a117fc7379c39607e66d4a1655b`](https://github.com/NixOS/nixpkgs/commit/f6c5831051445a117fc7379c39607e66d4a1655b)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28599314138/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/c1g7c8xb2dh8jxxrww5gvb5b6a8cjyn9-python3.14-showit-1.1.4-dist \
  /nix/store/12z4kcg1k9srmlhkmmfbwq4dlbkh18ca-python3.14-showit-1.1.4 \
  /nix/store/yi80d908cb9mk913cszsf5xw9qbdfczs-python3.13-showit-1.1.4-dist \
  /nix/store/x4lnnvv66k89zpx6p9i293gvyb8gqg7g-python3.13-showit-1.1.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/h5b127ww8qjcpw8ipgvk7hhx57h7c7n5-python3.14-showit-1.1.4 \
  /nix/store/vnrcxgcylnpzrhkjf1i3xj6pqwxwagfx-python3.14-showit-1.1.4-dist \
  /nix/store/zv8aaf9ndr7w8xpvdnsavvh0ndbrfiz3-python3.13-showit-1.1.4-dist \
  /nix/store/vq2sq0n3m9c540iksmsby6qdbpzc91i3-python3.13-showit-1.1.4
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7lrly4nknixhl7vzzfwlfw09j7p5qlj1-python3.14-showit-1.1.4-dist \
  /nix/store/rqxxcx0sfxgcpnv7d52w37pqzh9ry947-python3.13-showit-1.1.4 \
  /nix/store/kc3b6xk22r9a5gl3fwvnjp9jn97qh365-python3.13-showit-1.1.4-dist \
  /nix/store/hk3r7478zkhvksi3lygsmdv50ip08hza-python3.14-showit-1.1.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/i4d4yg1pb4j85kbyrr6ay2lxrma4zpyx-python3.13-showit-1.1.4-dist \
  /nix/store/w8ifnk78kcrzk6k3kyqj76znw2qhkd23-python3.14-showit-1.1.4 \
  /nix/store/8l63mkai17sp30dm3ff8cqs28fq5il61-python3.13-showit-1.1.4 \
  /nix/store/fychh5khlyfhwzfqci372v7c8ws0jrq0-python3.14-showit-1.1.4-dist
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- python313Packages.showit
- python314Packages.showit

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- python313Packages.showit
- python314Packages.showit

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.showit
- python314Packages.showit

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.showit
- python314Packages.showit
