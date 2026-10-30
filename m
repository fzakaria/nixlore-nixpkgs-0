From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-nvidia-gpu-exporter: 1.15.1 -> 2.0.0
Date: Fri, 30 Oct 2026 09:28:45 +0000
Message-ID: <579500.c6519489895@nixpkgs.nixlore.dev>
In-Reply-To: <579500@nixpkgs.nixlore.dev>
References: <579500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579500#issuecomment-6519489895
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579500`
Commit: [`ccd1b58a893109f3b9ea9a89dee04a98503df85d`](https://github.com/NixOS/nixpkgs/commit/ccd1b58a893109f3b9ea9a89dee04a98503df85d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ccd1b58a893109f3b9ea9a89dee04a98503df85d..pull/579500/head))
Merge: [`48fd5e14cc07e4151200c3432f8e467a7af26143`](https://github.com/NixOS/nixpkgs/commit/48fd5e14cc07e4151200c3432f8e467a7af26143)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41031473961/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p7p5h585ki7ibc9ik7a97z0phl6rkrm9-prometheus-nvidia-gpu-exporter-1.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/12ryxkin57g8bzf87g4s1gdpfi29fh3i-prometheus-nvidia-gpu-exporter-1.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-nvidia-gpu-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-nvidia-gpu-exporter

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- prometheus-nvidia-gpu-exporter
