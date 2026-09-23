From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustinel: init at 1.8.0
Date: Wed, 23 Sep 2026 01:29:36 +0000
Message-ID: <565978.c5787399521@nixpkgs.nixlore.dev>
In-Reply-To: <565978@nixpkgs.nixlore.dev>
References: <565978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565978#issuecomment-5787399521
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 565978`
Commit: [`9381446384058754b0a6ca58fea85abe003bf303`](https://github.com/NixOS/nixpkgs/commit/9381446384058754b0a6ca58fea85abe003bf303) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9381446384058754b0a6ca58fea85abe003bf303..pull/565978/head))
Merge: [`6c4d40d6caa81596d2d7a99d3bfe4d910dced9b7`](https://github.com/NixOS/nixpkgs/commit/6c4d40d6caa81596d2d7a99d3bfe4d910dced9b7)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/35805616609/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/jbzngn4i239dxs7f3wy1bg6cnlq9rhv9-rustinel-1.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/dnjhm3hpihivx61iwr8f2wcbz0fyv4ir-rustinel-1.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/7jwhxhgbpsacjp5zyk4qa397yrrcd7cl-rustinel-1.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rustinel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rustinel

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rustinel
