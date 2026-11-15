From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitsign: 0.17.1 -> 0.18.0
Date: Sun, 15 Nov 2026 00:13:53 +0000
Message-ID: <588026.c6886422449@nixpkgs.nixlore.dev>
In-Reply-To: <588026@nixpkgs.nixlore.dev>
References: <588026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588026#issuecomment-6886422449
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588026`
Commit: [`6b0d0911a2732b06d64d6d57be8309611aaf7652`](https://github.com/NixOS/nixpkgs/commit/6b0d0911a2732b06d64d6d57be8309611aaf7652) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b0d0911a2732b06d64d6d57be8309611aaf7652..pull/588026/head))
Merge: [`dc4b00213a1b5a8df6befcedf73e8f4e6613b595`](https://github.com/NixOS/nixpkgs/commit/dc4b00213a1b5a8df6befcedf73e8f4e6613b595)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43656275799/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ncmim92ysfsxlbvfmfk220w0mavh0ai6-gitsign-0.18.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7ij45nc7j1f1l0a3k8r9g6hv9b5i0n0h-gitsign-0.18.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitsign

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitsign

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gitsign
