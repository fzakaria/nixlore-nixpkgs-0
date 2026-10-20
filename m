From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwe: init at 0.3.3-a
Date: Tue, 20 Oct 2026 01:14:09 +0000
Message-ID: <454085.c6281001130@nixpkgs.nixlore.dev>
In-Reply-To: <454085@nixpkgs.nixlore.dev>
References: <454085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454085#issuecomment-6281001130
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 454085`
Commit: [`52af79c74501751533501f3900cff9729ac464a9`](https://github.com/NixOS/nixpkgs/commit/52af79c74501751533501f3900cff9729ac464a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/52af79c74501751533501f3900cff9729ac464a9..pull/454085/head))
Merge: [`a1eb29fc8293870387c81844bd09ec1d96735c28`](https://github.com/NixOS/nixpkgs/commit/a1eb29fc8293870387c81844bd09ec1d96735c28)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39351672744/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rw3x2rnm0dnyvnzs61hgyh2qgmhra2qd-qwe-0.3.3-a
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2iizmx3320hll9bvjnzhm8mlwlfsh2ld-qwe-0.3.3-a
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p57qkinzwp4f6vhk1dxawv1n3gbxa1c0-qwe-0.3.3-a
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- qwe

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- qwe

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- qwe
