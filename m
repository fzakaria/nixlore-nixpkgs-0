From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.10.4 -> 0.10.5
Date: Sat, 09 May 2026 22:54:50 +0000
Message-ID: <518511.c4413895344@nixpkgs.nixlore.dev>
In-Reply-To: <518511@nixpkgs.nixlore.dev>
References: <518511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518511#issuecomment-4413895344
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518511`
Commit: [`f4513092a3c0356888ed3e63d215edea5f8e4514`](https://github.com/NixOS/nixpkgs/commit/f4513092a3c0356888ed3e63d215edea5f8e4514) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4513092a3c0356888ed3e63d215edea5f8e4514..pull/518511/head))
Merge: [`0a278add23ab8378c87376bcc84ccd5c9c3389bc`](https://github.com/NixOS/nixpkgs/commit/0a278add23ab8378c87376bcc84ccd5c9c3389bc)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/25613740746

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518511-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/m1wvwc3lm751gq2hsss9jracy5xy2x2s-jjui-0.10.5 \
  /nix/store/r7bgf42r5ysmc97d4phx8s8v5myv92x6-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518511-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/y3n9c7qnwn21ykivlgq4272pp1ssvyjv-jjui-0.10.5 \
  /nix/store/j11kvf8bc876wmd614m2vhbyjjmvvvx4-config-nix-unit
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518511-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/mabrr8vlwayk1x60qrc2fajcd7k6h2rk-jjui-0.10.5 \
  /nix/store/5sf569dn1i2c3prvqh8ivrbb8lnpy94y-config-nix-unit
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518511-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/db1w1bqd5pnvjl4z5887r8p2r0h6pygl-jjui-0.10.5 \
  /nix/store/kprifs751f44rr7vw4slg39dy4hj8p96-config-nix-unit
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- jjui
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- jjui
- tests.config-nix-unit

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- jjui
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- jjui
- tests.config-nix-unit
