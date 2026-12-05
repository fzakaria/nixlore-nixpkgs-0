From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rage: skip racy tests
Date: Sat, 05 Dec 2026 16:50:31 +0000
Message-ID: <598013.c7441639768@nixpkgs.nixlore.dev>
In-Reply-To: <598013@nixpkgs.nixlore.dev>
References: <598013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598013#issuecomment-7441639768
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 598013 --tests`
Commit: [`7dfe97889e611a55206c77dd0bccc9cf91617109`](https://github.com/NixOS/nixpkgs/commit/7dfe97889e611a55206c77dd0bccc9cf91617109) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7dfe97889e611a55206c77dd0bccc9cf91617109..pull/598013/head))
Merge: [`9ef6d9007fcf990841e1567fd8a85ac8c5f72be1`](https://github.com/NixOS/nixpkgs/commit/9ef6d9007fcf990841e1567fd8a85ac8c5f72be1)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/47543260099/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/amncjldgah8d45wg7v7lhrj98k9wr575-age-plugin-ledger-0.1.2 \
  /nix/store/8cch2m9cjckqbvci4771hiqhxmh0yla2-rage-0.13.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/rqgp83na1ryv9hdpdx7sks2mkfmivnpz-age-plugin-ledger-0.1.2 \
  /nix/store/fgmcqqjlc4bj4cln970lf4wvbsxizi7x-rage-0.13.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/a6n8l7620jnbqm22pn7xqrd3fy74vn6f-rage-0.13.0 \
  /nix/store/nwwzb1yy1aj6mw3ys7s18v05k50gdcx8-age-plugin-ledger-0.1.2
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- rage
- age-plugin-ledger

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- age-plugin-ledger
- rage

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- age-plugin-ledger
- rage
