From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbittorrent-nox: 5.3.0 -> 5.3.1
Date: Tue, 24 Nov 2026 21:26:46 +0000
Message-ID: <592531.c7144939530@nixpkgs.nixlore.dev>
In-Reply-To: <592531@nixpkgs.nixlore.dev>
References: <592531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592531#issuecomment-7144939530
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592531`
Commit: [`b368629c0545010cbaf306e7cfc8bccd1f09d4c1`](https://github.com/NixOS/nixpkgs/commit/b368629c0545010cbaf306e7cfc8bccd1f09d4c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b368629c0545010cbaf306e7cfc8bccd1f09d4c1..pull/592531/head))
Merge: [`d9acb2c5dd8c58a078e265f35a5ff6f4d1337745`](https://github.com/NixOS/nixpkgs/commit/d9acb2c5dd8c58a078e265f35a5ff6f4d1337745)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45486645234/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7a3lsck7xnkai8n5wzpbx5xnx2bga3m9-qbittorrent-5.3.1 \
  /nix/store/lvx3z270pc6ylr9fmdi98cr4a7v963z2-qbittorrent-nox-5.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gahwqsn1qyl0kgaawsix828hp2p4s3jp-qbittorrent-5.3.1 \
  /nix/store/z445h51xpb3hqwp4lmjxz14gs08mycdb-qbittorrent-nox-5.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n7md3w81wf6xw5ki54xgk8712x19nl5d-qbittorrent-nox-5.3.1 \
  /nix/store/fdk5mnq4z5id05nqmy5ifz2w8ip4hb87-qbittorrent-5.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- qbittorrent-nox
- qbittorrent

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- qbittorrent
- qbittorrent-nox

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- qbittorrent
- qbittorrent-nox
