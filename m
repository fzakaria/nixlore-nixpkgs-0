From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jobspy: fix build
Date: Fri, 17 Oct 2025 04:57:57 +0000
Message-ID: <452719.c3413889010@nixpkgs.nixlore.dev>
In-Reply-To: <452719@nixpkgs.nixlore.dev>
References: <452719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452719#issuecomment-3413889010
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452719`
Commit: [`c97166492f2d605249e75ff20e6bf32ea03c4395`](https://github.com/NixOS/nixpkgs/commit/c97166492f2d605249e75ff20e6bf32ea03c4395) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c97166492f2d605249e75ff20e6bf32ea03c4395..pull/452719/head))
Merge: [`d5064964095ce833b34b1a4c33f38f9af8a319d0`](https://github.com/NixOS/nixpkgs/commit/d5064964095ce833b34b1a4c33f38f9af8a319d0)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/18582738334

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452719-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/r9z8kysvqf9a7ifhb8wbws92adjxihim-python3.12-jobspy-1.1.79 \
  /nix/store/pzvcvc1gsmvh6n0fcszg2gyl9zd74mcr-python3.12-jobspy-1.1.79-dist \
  /nix/store/l4l423f4nq3pzp25wgg0srz72gqg0kmc-python3.13-jobspy-1.1.79 \
  /nix/store/2fr2956g428lfj9lrvr0fmjz09l59b09-python3.13-jobspy-1.1.79-dist \
  /nix/store/ip9bhwz7nhcjrhi15si2f8366vssg1g3-pkgs-lib-formats-tests
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452719-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/1qrw5da6jnbpnlnzan386dg4csq1v0m2-python3.12-jobspy-1.1.79 \
  /nix/store/6c8x4pi516f5fxifylhzs0a4b88y13ar-python3.12-jobspy-1.1.79-dist \
  /nix/store/r87g0pv1cm1qjd890p3878v1qr6c40n9-python3.13-jobspy-1.1.79 \
  /nix/store/34kcb02p4b4kgp50151v6nj727x4a7rk-python3.13-jobspy-1.1.79-dist \
  /nix/store/grmnp50gif21i5974qa15lfzm7y3dz2w-pkgs-lib-formats-tests
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-452719-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/3icdhwh2q23pb8na8lr194i5ds5k71pn-python3.12-jobspy-1.1.79 \
  /nix/store/ckvmhlp17r7qx2gdvv60yp1dhrlsbq6r-python3.12-jobspy-1.1.79-dist \
  /nix/store/f6cvp4mqgizcjv0fnw6i6ypwwdrfi2zk-python3.13-jobspy-1.1.79 \
  /nix/store/kzcr92hz05c1afs0fbgd038abh7l4y1n-python3.13-jobspy-1.1.79-dist \
  /nix/store/kbfqpa2jznnkzzgjs6vrygbqqxw2f92h-pkgs-lib-formats-tests
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-452719-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/n91r6cqxw4nfslvc2dia45n5wpm2xgx4-python3.12-jobspy-1.1.79 \
  /nix/store/0g3qa12dcr1mhgn345plrvkyzb2krb4v-python3.12-jobspy-1.1.79-dist \
  /nix/store/b5ryk5lfp1a59z5mrbf8m5720rrfngwi-python3.13-jobspy-1.1.79 \
  /nix/store/c304k9yag1ka43nip1fbw759l7j72351-python3.13-jobspy-1.1.79-dist \
  /nix/store/5gfi127z0hgqwrvwi6i1r7gwds7bjr0w-pkgs-lib-formats-tests
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python312Packages.jobspy
- python312Packages.jobspy.dist
- python313Packages.jobspy
- python313Packages.jobspy.dist
- tests.pkgs-lib

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python312Packages.jobspy
- python312Packages.jobspy.dist
- python313Packages.jobspy
- python313Packages.jobspy.dist
- tests.pkgs-lib

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- python312Packages.jobspy
- python312Packages.jobspy.dist
- python313Packages.jobspy
- python313Packages.jobspy.dist
- tests.pkgs-lib

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- python312Packages.jobspy
- python312Packages.jobspy.dist
- python313Packages.jobspy
- python313Packages.jobspy.dist
- tests.pkgs-lib
