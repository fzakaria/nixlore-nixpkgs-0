From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtm: 2026.10.05 -> 2026.10.12
Date: Sat, 24 Oct 2026 23:22:22 +0000
Message-ID: <578119.c6390827367@nixpkgs.nixlore.dev>
In-Reply-To: <578119@nixpkgs.nixlore.dev>
References: <578119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578119#issuecomment-6390827367
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578119`
Commit: [`d2c28ef5b13f791188cd859821122a6c5be85d6a`](https://github.com/NixOS/nixpkgs/commit/d2c28ef5b13f791188cd859821122a6c5be85d6a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d2c28ef5b13f791188cd859821122a6c5be85d6a..pull/578119/head))
Merge: [`6a5df9b8c2baa203d9687ebcf99ec3e616dbfc89`](https://github.com/NixOS/nixpkgs/commit/6a5df9b8c2baa203d9687ebcf99ec3e616dbfc89)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40141974289/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p20xnqpmyc1rmmfr2k2jmij17hszb1mn-vtm-2026.10.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zph54g0d2r1b0gmyzy423qpy1nlc7ml5-vtm-2026.10.12
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/64xb2n8fha3ikzr89d9bfrm1psyqf2nk-vtm-2026.10.12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vtm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vtm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vtm
