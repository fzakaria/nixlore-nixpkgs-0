From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyzotero: 1.11.0 -> 1.13.0
Date: Tue, 26 May 2026 21:50:04 +0000
Message-ID: <515041.c4549269687@nixpkgs.nixlore.dev>
In-Reply-To: <515041@nixpkgs.nixlore.dev>
References: <515041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515041#issuecomment-4549269687
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515041`
Commit: [`3c878800467c7b5540020d9218aee01f4c3019b1`](https://github.com/NixOS/nixpkgs/commit/3c878800467c7b5540020d9218aee01f4c3019b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3c878800467c7b5540020d9218aee01f4c3019b1..pull/515041/head))
Merge: [`54283b57105ff60f6cdac76eba37a0cafd956c3d`](https://github.com/NixOS/nixpkgs/commit/54283b57105ff60f6cdac76eba37a0cafd956c3d)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/26476951683

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515041-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/zc9zz39200jj6nilass3m0vgaa94xbw6-python3.13-pyzotero-1.12.0 \
  /nix/store/24zcjj1yq2qvpka8cd7dr71w1wd4b8fi-python3.13-pyzotero-1.12.0-dist \
  /nix/store/a5bcfnhz20jcrc1c6h6dn12i2m61i9q7-python3.14-pyzotero-1.12.0 \
  /nix/store/21c6l0fplk7n4jf04yksdjsfw3jl429r-python3.14-pyzotero-1.12.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515041-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/1h2n9pf1sgnllq7ylvm8gcmrn4r85d7r-python3.13-pyzotero-1.12.0 \
  /nix/store/9g0kjcgg222n5c0vbkvzv516w6q43m7s-python3.13-pyzotero-1.12.0-dist \
  /nix/store/30p249nvdi349hhdcw845c79hr8rnidm-python3.14-pyzotero-1.12.0 \
  /nix/store/pwd4625i33ln1x7q19fh4723hmvrn0pv-python3.14-pyzotero-1.12.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515041-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/4rnlvkx2nm8rmzs2lrdvpgzb6cwn16ah-python3.13-pyzotero-1.12.0 \
  /nix/store/lkn5x9c5477axgn3pza4k02cs4xf8qb8-python3.13-pyzotero-1.12.0-dist \
  /nix/store/7zgry867n70zl6df9fa0lq8b665s4ypv-python3.14-pyzotero-1.12.0 \
  /nix/store/335zx17r06xwdnm7qn7932ym1zflbbpl-python3.14-pyzotero-1.12.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515041-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/7k0gzprk41bfhyj3fqqwicwmh3dkxak6-python3.13-pyzotero-1.12.0 \
  /nix/store/yi69v8a2dydwp18nczx8g9npwpzggh31-python3.13-pyzotero-1.12.0-dist \
  /nix/store/08wdc0yq6pzlpavlk5953zwix9xbx68f-python3.14-pyzotero-1.12.0 \
  /nix/store/n19lkyz81hackkgc9r0p468faxbxxpxk-python3.14-pyzotero-1.12.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.pyzotero
- python313Packages.pyzotero.dist
- python314Packages.pyzotero
- python314Packages.pyzotero.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.pyzotero
- python313Packages.pyzotero.dist
- python314Packages.pyzotero
- python314Packages.pyzotero.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.pyzotero
- python313Packages.pyzotero.dist
- python314Packages.pyzotero
- python314Packages.pyzotero.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.pyzotero
- python313Packages.pyzotero.dist
- python314Packages.pyzotero
- python314Packages.pyzotero.dist
