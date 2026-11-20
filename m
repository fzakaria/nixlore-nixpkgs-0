From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codebook: 0.3.43 -> 0.4.1
Date: Fri, 20 Nov 2026 21:09:27 +0000
Message-ID: <590759.c7050681220@nixpkgs.nixlore.dev>
In-Reply-To: <590759@nixpkgs.nixlore.dev>
References: <590759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590759#issuecomment-7050681220
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590759`
Commit: [`c945d823f8b79e43bc92c7c5b4a8b7dcd713e0c2`](https://github.com/NixOS/nixpkgs/commit/c945d823f8b79e43bc92c7c5b4a8b7dcd713e0c2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c945d823f8b79e43bc92c7c5b4a8b7dcd713e0c2..pull/590759/head))
Merge: [`33091bc7c1565ee966b84cde1e1c0313ffae6ef6`](https://github.com/NixOS/nixpkgs/commit/33091bc7c1565ee966b84cde1e1c0313ffae6ef6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44816066897/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a1brxik1rj7v9i21w7fp5xbs8db4nrw9-codebook-0.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fy7xj9lnz77z8idnykxc8s3pi63wyq58-codebook-0.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/arws2cgw2krsvs2a6gwsbq82l6gpx8xs-codebook-0.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- codebook

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- codebook

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- codebook
