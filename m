From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyssh: 20260601 -> 20261016
Date: Thu, 22 Oct 2026 18:46:35 +0000
Message-ID: <562487.c6348593921@nixpkgs.nixlore.dev>
In-Reply-To: <562487@nixpkgs.nixlore.dev>
References: <562487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562487#issuecomment-6348593921
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562487`
Commit: [`5a2a7a6f4138be27cdacf8d2c0919c5545b87049`](https://github.com/NixOS/nixpkgs/commit/5a2a7a6f4138be27cdacf8d2c0919c5545b87049) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a2a7a6f4138be27cdacf8d2c0919c5545b87049..pull/562487/head))
Merge: [`d8fa9028395356ce2687986a046e23a6b1af1b7f`](https://github.com/NixOS/nixpkgs/commit/d8fa9028395356ce2687986a046e23a6b1af1b7f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39833761516/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/58liinfc18yb0dayjpbdh1gdz5zi67yz-tinyssh-20261001
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r3hr9b62wy2klqjiif53w7ifcbbn5057-tinyssh-20261001
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w04c6q99hgjb1xh6vsqkxplcyxsgkxis-tinyssh-20261001
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tinyssh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tinyssh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tinyssh
