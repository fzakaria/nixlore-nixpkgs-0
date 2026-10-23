From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urlscan: 1.0.9 -> 1.2.0
Date: Fri, 23 Oct 2026 07:49:18 +0000
Message-ID: <554977.c6360146652@nixpkgs.nixlore.dev>
In-Reply-To: <554977@nixpkgs.nixlore.dev>
References: <554977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554977#issuecomment-6360146652
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554977`
Commit: [`6390a3d2fac5380a5f393fbded1f1b18a1e81db1`](https://github.com/NixOS/nixpkgs/commit/6390a3d2fac5380a5f393fbded1f1b18a1e81db1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6390a3d2fac5380a5f393fbded1f1b18a1e81db1..pull/554977/head))
Merge: [`5ea265ef82d9edc6bd72cf01fe29e9d70ba5fb21`](https://github.com/NixOS/nixpkgs/commit/5ea265ef82d9edc6bd72cf01fe29e9d70ba5fb21)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39919915840/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lhf5gmbj8mg7892z9gf8470ii7y6ph5i-urlscan-1.2.0-dist \
  /nix/store/dqx2n3m62ny10k5inb77w1il4x3w8bc5-urlscan-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3ql0ahyimbl47h1q1b1kv93pw90vndmz-urlscan-1.2.0-dist \
  /nix/store/hhcib3s00a3vp939r81n6alimhyiyr7q-urlscan-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3722shj33rfgks00bj2pqh4viwlsrndm-urlscan-1.2.0 \
  /nix/store/n06x7xaijq1gnjz3lvncdschj9j92y2g-urlscan-1.2.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- urlscan

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- urlscan

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- urlscan
