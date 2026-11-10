From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg_exporter: 1.5.0 -> 1.6.0
Date: Tue, 10 Nov 2026 14:04:14 +0000
Message-ID: <586035.c6769370258@nixpkgs.nixlore.dev>
In-Reply-To: <586035@nixpkgs.nixlore.dev>
References: <586035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586035#issuecomment-6769370258
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 586035`
Commit: [`565d8b193d45f91aced241e7d72e38eadda4f4b3`](https://github.com/NixOS/nixpkgs/commit/565d8b193d45f91aced241e7d72e38eadda4f4b3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/565d8b193d45f91aced241e7d72e38eadda4f4b3..pull/586035/head))
Merge: [`8d51eea81fec0236b856a83356a75598038db073`](https://github.com/NixOS/nixpkgs/commit/8d51eea81fec0236b856a83356a75598038db073)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/42829339364/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/sm04gyb0lsw77kgacdbd0axjxjch7mg8-pg_exporter-1.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/58p48jsk1l9nfidns846shkvdpii9fj6-pg_exporter-1.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/5lczq4p702s3zzj4yfh596qdvl36qfv6-pg_exporter-1.6.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- pg_exporter

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- pg_exporter

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- pg_exporter
