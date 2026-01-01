From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptolyzer: 1.0.0 -> 1.0.2
Date: Thu, 01 Jan 2026 00:23:09 +0000
Message-ID: <475731.c3703095040@nixpkgs.nixlore.dev>
In-Reply-To: <475731@nixpkgs.nixlore.dev>
References: <475731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475731#issuecomment-3703095040
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475731`
Commit: [`73d2b5f8da4308c836f3349ac4f34adf89688c25`](https://github.com/NixOS/nixpkgs/commit/73d2b5f8da4308c836f3349ac4f34adf89688c25) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/73d2b5f8da4308c836f3349ac4f34adf89688c25..pull/475731/head))
Merge: [`7a22a76a41a31f509ac1cf05b0c42a26b2301219`](https://github.com/NixOS/nixpkgs/commit/7a22a76a41a31f509ac1cf05b0c42a26b2301219)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/20629464179

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475731-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/cd10n8nihxg6hnp9xwkbfc8hz58j63dd-python3.13-cryptolyzer-1.0.2 \
  /nix/store/0a3hiybpx3qv1v7xlqyn334p13hrm9fy-python3.13-cryptolyzer-1.0.2-dist \
  /nix/store/4j4mcxdnw6c89a9fiqvzq1cks2pq3gnv-python3.14-cryptolyzer-1.0.2 \
  /nix/store/b20g3f7qqyii8xm1c0kryfm0mp5l98ap-python3.14-cryptolyzer-1.0.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475731-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/cc1snz207x991zv562v7z51b0f0dgmmn-python3.13-cryptolyzer-1.0.2 \
  /nix/store/w902g54023sgmc149fhphacx63k3b1lr-python3.13-cryptolyzer-1.0.2-dist \
  /nix/store/pqdpk3rwnrla2q09m7p77mx88cqmm4ww-python3.14-cryptolyzer-1.0.2 \
  /nix/store/04wz2wddc4p58g0qp2f2i2ibwm5fj3fp-python3.14-cryptolyzer-1.0.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475731-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/9dp1x9zvlxlf8liv12n34msrb7cdg9rl-python3.13-cryptolyzer-1.0.2 \
  /nix/store/cgwphh18a3g06glvkr7g25cvvnvkhrdk-python3.13-cryptolyzer-1.0.2-dist \
  /nix/store/pzrlmdn84mcd7f67kkh4rd4dgijy8qc4-python3.14-cryptolyzer-1.0.2 \
  /nix/store/96f8ps1z4lvbhvvz8frhvfn0v9llh2l9-python3.14-cryptolyzer-1.0.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475731-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/47xqlja2nsgypv5rxx268wn4sdk90f49-python3.13-cryptolyzer-1.0.2 \
  /nix/store/ic1w4ijjwkgh9vfndkr99lpg3wbfdwcn-python3.13-cryptolyzer-1.0.2-dist \
  /nix/store/rmgmd6mvqp9654vf1nn4yfzfbw0mzy3y-python3.14-cryptolyzer-1.0.2 \
  /nix/store/pxib42lcjm5rarf26da8hddws93h1ffj-python3.14-cryptolyzer-1.0.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- cryptolyzer (python313Packages.cryptolyzer)
- cryptolyzer.dist (python313Packages.cryptolyzer.dist)
- python314Packages.cryptolyzer
- python314Packages.cryptolyzer.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- cryptolyzer (python313Packages.cryptolyzer)
- cryptolyzer.dist (python313Packages.cryptolyzer.dist)
- python314Packages.cryptolyzer
- python314Packages.cryptolyzer.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- cryptolyzer (python313Packages.cryptolyzer)
- cryptolyzer.dist (python313Packages.cryptolyzer.dist)
- python314Packages.cryptolyzer
- python314Packages.cryptolyzer.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- cryptolyzer (python313Packages.cryptolyzer)
- cryptolyzer.dist (python313Packages.cryptolyzer.dist)
- python314Packages.cryptolyzer
- python314Packages.cryptolyzer.dist
