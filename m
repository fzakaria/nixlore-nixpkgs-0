From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dufs: 0.46.0 -> 0.47.0
Date: Tue, 20 Oct 2026 02:52:07 +0000
Message-ID: <575118.c6282209846@nixpkgs.nixlore.dev>
In-Reply-To: <575118@nixpkgs.nixlore.dev>
References: <575118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575118#issuecomment-6282209846
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575118`
Commit: [`fab418a4038c8c9e5deb160f8e43fcdfc21eff90`](https://github.com/NixOS/nixpkgs/commit/fab418a4038c8c9e5deb160f8e43fcdfc21eff90) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fab418a4038c8c9e5deb160f8e43fcdfc21eff90..pull/575118/head))
Merge: [`73bf8d09c2da291333b42be28143785c951ed8ec`](https://github.com/NixOS/nixpkgs/commit/73bf8d09c2da291333b42be28143785c951ed8ec)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39359874661/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nck1ah0v34qr0lxsnajmamgx0rx98rbk-dufs-0.47.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y0cppmf8mj2yssxq5jrkd05qhkcsqbs8-dufs-0.47.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/znyairghkd0s3mhprjlak3n9bs68fhqd-dufs-0.47.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dufs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dufs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dufs
