From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] podman-desktop: 1.26.2 -> 1.28.2
Date: Sat, 04 Jul 2026 07:57:50 +0000
Message-ID: <538317.c4881209762@nixpkgs.nixlore.dev>
In-Reply-To: <538317@nixpkgs.nixlore.dev>
References: <538317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538317#issuecomment-4881209762
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 538317`
Commit: [`80d4b8cb95c1bd72f22c323bd904befc47653831`](https://github.com/NixOS/nixpkgs/commit/80d4b8cb95c1bd72f22c323bd904befc47653831) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/80d4b8cb95c1bd72f22c323bd904befc47653831..pull/538317/head))
Merge: [`eef4e17bd710339f6fb3060c5dbb1a8be9718fc6`](https://github.com/NixOS/nixpkgs/commit/eef4e17bd710339f6fb3060c5dbb1a8be9718fc6)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28699386361/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/g7g4w0pw5hhrl327vxmsz0dmcndbzs3g-podman-desktop-1.28.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/llvk84rsv9jfw44kvcvl550i58s32hkc-podman-desktop-1.28.2
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/bwhwak5gh2bp6fqibz8c1h8z4si61qq2-podman-desktop-1.28.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/vzwaj7kh7r2k7kxx4mizadgrpal4di2h-podman-desktop-1.28.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- podman-desktop

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- podman-desktop

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- podman-desktop

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- podman-desktop
