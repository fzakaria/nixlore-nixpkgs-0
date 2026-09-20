From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gx: modernize
Date: Sun, 20 Sep 2026 18:30:32 +0000
Message-ID: <546049.c5751765478@nixpkgs.nixlore.dev>
In-Reply-To: <546049@nixpkgs.nixlore.dev>
References: <546049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546049#issuecomment-5751765478
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 546049`
Commit: [`e5a931a03658b516b2a86263cce8ee2d993a8076`](https://github.com/NixOS/nixpkgs/commit/e5a931a03658b516b2a86263cce8ee2d993a8076) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e5a931a03658b516b2a86263cce8ee2d993a8076..pull/546049/head))
Merge: [`0df9889e7eb1980fb0a828765fa9ecc599a409b5`](https://github.com/NixOS/nixpkgs/commit/0df9889e7eb1980fb0a828765fa9ecc599a409b5)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/35529055361/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/a2gg55hp33gg6q26qn931rdnjaa4w78n-gx-0.14.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/c75dxm29sw97kjrljr4psrzv2df05y8i-gx-0.14.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/in1pnrkav14jgpkih71xymaysvaypn15-gx-0.14.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gx

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gx
