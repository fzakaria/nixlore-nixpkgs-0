From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kyverno: 1.19.2 -> 1.20.0
Date: Thu, 12 Nov 2026 15:36:06 +0000
Message-ID: <587192.c6828068476@nixpkgs.nixlore.dev>
In-Reply-To: <587192@nixpkgs.nixlore.dev>
References: <587192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587192#issuecomment-6828068476
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587192`
Commit: [`2e955ca490291f93a8dfd4ce083001f7e05f608d`](https://github.com/NixOS/nixpkgs/commit/2e955ca490291f93a8dfd4ce083001f7e05f608d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2e955ca490291f93a8dfd4ce083001f7e05f608d..pull/587192/head))
Merge: [`cd0ab5b4d75dd60f09b775f232e87ac61765acf1`](https://github.com/NixOS/nixpkgs/commit/cd0ab5b4d75dd60f09b775f232e87ac61765acf1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43242460533/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8hir9z19xf68jbxzbpb6q204fap88a8d-kyverno-1.20.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jznnpfdxj5pm8ml4pyv2j6pxkh876drq-kyverno-1.20.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gcqwh4j8ywhlapgiq74k1f8sigz68qn5-kyverno-1.20.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kyverno

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kyverno

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kyverno
