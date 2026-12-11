From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny{,-desktop}: 5.0.1 -> 5.0.2
Date: Fri, 11 Dec 2026 00:53:32 +0000
Message-ID: <600072.c7605828463@nixpkgs.nixlore.dev>
In-Reply-To: <600072@nixpkgs.nixlore.dev>
References: <600072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600072#issuecomment-7605828463
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 600072`
Commit: [`e12b69a3bb273262178bd432bcc9b047af58dbf7`](https://github.com/NixOS/nixpkgs/commit/e12b69a3bb273262178bd432bcc9b047af58dbf7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e12b69a3bb273262178bd432bcc9b047af58dbf7..pull/600072/head))
Merge: [`32e9d4abfd7ef84faab2889bcd1a0508e8a3a765`](https://github.com/NixOS/nixpkgs/commit/32e9d4abfd7ef84faab2889bcd1a0508e8a3a765)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/48681497094/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/h6bz0bp62cwmx9vwaj6h17r3wnyy5pk1-cinny-unwrapped-5.0.2 \
  /nix/store/skban2y4swpi2phxz3pwkwjdjv75rr12-cinny-desktop-5.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/lz5v8p7gvh3zbhs9sand6g61yshn35z6-cinny-desktop-5.0.2 \
  /nix/store/dzjnxynbxq0xdid0vsbm8h1xmsdzggn5-cinny-unwrapped-5.0.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/8wsmdvpzypwykff0dd9fjyf02lbsd0x4-cinny-unwrapped-5.0.2 \
  /nix/store/h2k0b4x1grr3xxgj0ds1g1cwb2rb0srd-cinny-desktop-5.0.2
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- cinny (cinny-unwrapped)
- cinny-desktop

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- cinny (cinny-unwrapped)
- cinny-desktop

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- cinny (cinny-unwrapped)
- cinny-desktop
