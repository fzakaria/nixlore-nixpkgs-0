From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sparklines: Switch to pyproject and switch license GPLv3+ -> MIT
Date: Thu, 28 Aug 2025 18:57:46 +0000
Message-ID: <437984.c3234608824@nixpkgs.nixlore.dev>
In-Reply-To: <437984@nixpkgs.nixlore.dev>
References: <437984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437984#issuecomment-3234608824
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437984`
Commit: [`9710ae9ec27c05c8a0f63438bdce1b09a678a8de`](https://github.com/NixOS/nixpkgs/commit/9710ae9ec27c05c8a0f63438bdce1b09a678a8de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9710ae9ec27c05c8a0f63438bdce1b09a678a8de..pull/437984/head))
Merge: [`0c7e70d607e2456b1fe6c5f1bf4f00182f9c16c9`](https://github.com/NixOS/nixpkgs/commit/0c7e70d607e2456b1fe6c5f1bf4f00182f9c16c9)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/17304708211

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-437984-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/lrl9gr5c9b8vlivzxrh6x8s2pn42ggmg-python3.12-sparklines-0.7.0 \
  /nix/store/jw11xf9jc8rs0mz3lnr42d6ayrhlcjnb-python3.12-sparklines-0.7.0-dist \
  /nix/store/j9x2qg9prrd8qbj2vzbl3arybbx8mc3l-python3.13-sparklines-0.7.0 \
  /nix/store/30mrgq74wnn1gr9rk221n4kjjvm4czvl-python3.13-sparklines-0.7.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-437984-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/hb95nhrb9q6qliw4llcrb7myqw1nm1y5-python3.12-sparklines-0.7.0 \
  /nix/store/jld70435lmvjjb70mmdrl44whm8qknp7-python3.12-sparklines-0.7.0-dist \
  /nix/store/pzcb4av5b8pa9crbm6hdsbhrrrhcnz4s-python3.13-sparklines-0.7.0 \
  /nix/store/59izvri237g67jlxmcvhj0mc6x4gkli2-python3.13-sparklines-0.7.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-437984-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/cl0vrn1z837lvxys4sy092nk63m7yjkw-python3.12-sparklines-0.7.0 \
  /nix/store/fykky21m00bmypxfv0w8qb871mww60mr-python3.12-sparklines-0.7.0-dist \
  /nix/store/ykihz0g99pikx6gcz3lqa0gnkxfdy199-python3.13-sparklines-0.7.0 \
  /nix/store/02hjl2gvfl0lbgmxfwcsqsvwzq90czf7-python3.13-sparklines-0.7.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-437984-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/qa4nqwhcaci50rs5252c261znmy8d3zn-python3.12-sparklines-0.7.0 \
  /nix/store/nwgfxb0vrmvr38gxfx2kp23ki4fj7ifm-python3.12-sparklines-0.7.0-dist \
  /nix/store/3zgl9lpd92733n2jv95cis3vy2ssb9jp-python3.13-sparklines-0.7.0 \
  /nix/store/kfi3cnb0chr8245b2k65vhij833k1gsz-python3.13-sparklines-0.7.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.sparklines
- python312Packages.sparklines.dist
- python313Packages.sparklines
- python313Packages.sparklines.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.sparklines
- python312Packages.sparklines.dist
- python313Packages.sparklines
- python313Packages.sparklines.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.sparklines
- python312Packages.sparklines.dist
- python313Packages.sparklines
- python313Packages.sparklines.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.sparklines
- python312Packages.sparklines.dist
- python313Packages.sparklines
- python313Packages.sparklines.dist
