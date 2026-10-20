From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyschlage: 2026.9.0 -> 2026.10.1
Date: Tue, 20 Oct 2026 01:34:49 +0000
Message-ID: <575207.c6281253260@nixpkgs.nixlore.dev>
In-Reply-To: <575207@nixpkgs.nixlore.dev>
References: <575207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575207#issuecomment-6281253260
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575207`
Commit: [`71ecb7f7912fe10e346d62e2d27382f42aaa8cfe`](https://github.com/NixOS/nixpkgs/commit/71ecb7f7912fe10e346d62e2d27382f42aaa8cfe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/71ecb7f7912fe10e346d62e2d27382f42aaa8cfe..pull/575207/head))
Merge: [`e1bd410f526a23741ee887d3875e8408320bbde5`](https://github.com/NixOS/nixpkgs/commit/e1bd410f526a23741ee887d3875e8408320bbde5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39353563307/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j2mqgcimfdz4nybz4fk7ix2wal7cqvgf-python3.14-pyschlage-2026.10.0 \
  /nix/store/vmlw2dn3h076p224axrkv91kh2k1sq50-python3.13-pyschlage-2026.10.0 \
  /nix/store/r83wjhfzcgnba7099kjjj1sj00dkmh3r-python3.13-pyschlage-2026.10.0-dist \
  /nix/store/xp6izyb8lwcxqqlsczqv34vqwl5ds0bk-python3.14-pyschlage-2026.10.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ln5lncsp0wzb0ryzdsfp6vf20l6gpa0d-python3.13-pyschlage-2026.10.0 \
  /nix/store/1f796qrzcz66zh9gqqi512qywxdjvrss-python3.14-pyschlage-2026.10.0-dist \
  /nix/store/qvjil7m5v5x5cjylzmqcnhr57r3xkx9j-python3.13-pyschlage-2026.10.0-dist \
  /nix/store/qjn58vrjik8b0013nc3jbwqjmz69p4z0-python3.14-pyschlage-2026.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8hw879jz3xvqbdkxg04s91prcci0gcns-python3.13-pyschlage-2026.10.0 \
  /nix/store/mf49ymhb8639pza3ga38565rhi8dx6q1-python3.13-pyschlage-2026.10.0-dist \
  /nix/store/7cmf2nzh68h5agfd87yfcgq48mrrs8a3-python3.14-pyschlage-2026.10.0 \
  /nix/store/ph89a65fcjgrcll4r8d9y2dzkgkhyisk-python3.14-pyschlage-2026.10.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.schlage

  :white_check_mark: 2 packages built:

- python313Packages.pyschlage
- python314Packages.pyschlage

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.schlage

  :white_check_mark: 2 packages built:

- python314Packages.pyschlage
- python313Packages.pyschlage

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pyschlage
- python314Packages.pyschlage
