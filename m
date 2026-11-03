From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvi: 7.9.33 -> 8.0.34
Date: Tue, 03 Nov 2026 10:22:43 +0000
Message-ID: <581264.c6601062687@nixpkgs.nixlore.dev>
In-Reply-To: <581264@nixpkgs.nixlore.dev>
References: <581264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581264#issuecomment-6601062687
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581264`
Commit: [`bc25ff0d87792fd29a87b8f33c9267b13ca21cb6`](https://github.com/NixOS/nixpkgs/commit/bc25ff0d87792fd29a87b8f33c9267b13ca21cb6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc25ff0d87792fd29a87b8f33c9267b13ca21cb6..pull/581264/head))
Merge: [`10e9179c370b7ae105b74f7229db7cb8ac6f0ebb`](https://github.com/NixOS/nixpkgs/commit/10e9179c370b7ae105b74f7229db7cb8ac6f0ebb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41617643233/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r6kh8y2bspkg71nydwww0y1fiia0r6ys-openvi-8.0.34
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/99cjqskc4b93489q377vspdwa6w2gsar-openvi-8.0.34
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1mdb8fg75bbigx6rbjgjdjn68qby2xdb-openvi-8.0.34
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openvi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openvi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- openvi
