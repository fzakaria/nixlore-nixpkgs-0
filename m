From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kcgi: 0.10.8 -> 1.0.1; adopted
Date: Sat, 28 Mar 2026 09:26:37 +0000
Message-ID: <496521.c4147706616@nixpkgs.nixlore.dev>
In-Reply-To: <496521@nixpkgs.nixlore.dev>
References: <496521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496521#issuecomment-4147706616
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#496521](https://github.com/NixOS/nixpkgs/pull/496521)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496521`
Commit: [`df2bf49464c1a5930d1a44339c94261ff611a72e`](https://github.com/NixOS/nixpkgs/commit/df2bf49464c1a5930d1a44339c94261ff611a72e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df2bf49464c1a5930d1a44339c94261ff611a72e..pull/496521/head))
Merge: [`c6fc90360ee104d2c306b6c361d4244a2a6c4b39`](https://github.com/NixOS/nixpkgs/commit/c6fc90360ee104d2c306b6c361d4244a2a6c4b39)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/23682149112

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496521-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/8k1kwdbc4qaxcq1vc59ivqf0m3abdyhg-kcgi-1.0.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496521-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/wd3rqz4jc1h1yzspk7289mzy53ddlz21-kcgi-1.0.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-496521-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/0qczfpxw49rlvd5gy0m2vdgkrfnljaws-kcgi-1.0.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-496521-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/4lfcsl3gammi8nr295ma9532a6ggc7d9-kcgi-1.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kcgi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kcgi

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- kcgi

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- kcgi
