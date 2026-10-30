From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atto: init at 1.22-unstable-2026-10-29
Date: Fri, 30 Oct 2026 08:29:38 +0000
Message-ID: <580825.c6518513940@nixpkgs.nixlore.dev>
In-Reply-To: <580825@nixpkgs.nixlore.dev>
References: <580825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580825#issuecomment-6518513940
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 580825`
Commit: [`b59c3c809816b6ae7b727bcfd814d4aee586b304`](https://github.com/NixOS/nixpkgs/commit/b59c3c809816b6ae7b727bcfd814d4aee586b304) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b59c3c809816b6ae7b727bcfd814d4aee586b304..pull/580825/head))
Merge: [`1f41ebc6e2d39c7a91bf0c6b2c499fcf70322b9e`](https://github.com/NixOS/nixpkgs/commit/1f41ebc6e2d39c7a91bf0c6b2c499fcf70322b9e)

Triggered by @hmenke (1903556)
Logs: https://github.com/hmenke/nixpkgs-review-gha/actions/runs/41026352161/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/mqcjgam1chpzzsnlz16br6n1kk6qdavh-atto-1.22-unstable-2026-10-29-man \
  /nix/store/bdz62bfyn4xi93krrir521w5mwha2r3r-atto-1.22-unstable-2026-10-29
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/dj6m0mwnbmil57g656s7jvx31a9gsxmr-atto-1.22-unstable-2026-10-29 \
  /nix/store/2dhicnfx9a3d3125cwi7wyvgiq530xf1-atto-1.22-unstable-2026-10-29-man
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/v4l47jfc3vqy4b7g4v72rv03ih535xmq-atto-1.22-unstable-2026-10-29 \
  /nix/store/g612siy95jvmkhpy8n9wa7mzzww8cd8l-atto-1.22-unstable-2026-10-29-man
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- atto

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- atto

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- atto
