From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity-cli: clean up derivation and updateScript
Date: Wed, 03 Jun 2026 00:38:22 +0000
Message-ID: <527053.c4608106528@nixpkgs.nixlore.dev>
In-Reply-To: <527053@nixpkgs.nixlore.dev>
References: <527053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527053#issuecomment-4608106528
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527053`
Commit: [`0aefce6700874e5a326b0068d18e4c457d283f2c`](https://github.com/NixOS/nixpkgs/commit/0aefce6700874e5a326b0068d18e4c457d283f2c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0aefce6700874e5a326b0068d18e4c457d283f2c..pull/527053/head))
Merge: [`fab9efcf6eeb96bdc6cb22bbdbefb70064953c44`](https://github.com/NixOS/nixpkgs/commit/fab9efcf6eeb96bdc6cb22bbdbefb70064953c44)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/26856406346

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527053-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/spfb2f89gklgh9v6l9rrwsliihkr5182-antigravity-cli-1.0.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527053-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/lv47rz1yn8v6kcivdnx2avfn915cil5d-antigravity-cli-1.0.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527053-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/wsik7p0bmivg2y5cgk0r4kh5dqcshikr-antigravity-cli-1.0.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527053-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/xiwpqjz3bplbnh877xl1xzjf1i1is19b-antigravity-cli-1.0.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- antigravity-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- antigravity-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- antigravity-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- antigravity-cli
