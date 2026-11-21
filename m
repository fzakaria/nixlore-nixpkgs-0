From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turtle-build: 0.5.16 -> 0.5.19
Date: Sat, 21 Nov 2026 21:44:54 +0000
Message-ID: <591455.c7069691462@nixpkgs.nixlore.dev>
In-Reply-To: <591455@nixpkgs.nixlore.dev>
References: <591455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591455#issuecomment-7069691462
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591455`
Commit: [`a9d896ebbf57a95d29dddfc2bca2cb1bbb7b9781`](https://github.com/NixOS/nixpkgs/commit/a9d896ebbf57a95d29dddfc2bca2cb1bbb7b9781) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9d896ebbf57a95d29dddfc2bca2cb1bbb7b9781..pull/591455/head))
Merge: [`55a6d21edd3f1cd1ece8c8279915f2c4da3a0847`](https://github.com/NixOS/nixpkgs/commit/55a6d21edd3f1cd1ece8c8279915f2c4da3a0847)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44952497730/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yn2aii6mcjb0jw2hnhdacdmbaxcq66y3-turtle-build-0.5.19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hijcbb507mzibk86hcn9303za8nx2i6a-turtle-build-0.5.19
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/32yhcrlwl6hwkn9jh9yr416mpvqm758k-turtle-build-0.5.19
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- turtle-build

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- turtle-build

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- turtle-build
