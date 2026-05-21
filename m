From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock: enable strictDeps, structuredAttrs, add versionCheckHook
Date: Thu, 21 May 2026 06:32:25 +0000
Message-ID: <520759.c4505413225@nixpkgs.nixlore.dev>
In-Reply-To: <520759@nixpkgs.nixlore.dev>
References: <520759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520759#issuecomment-4505413225
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520759`
Commit: [`d4664f1234f9b93732017d569fa74afb99f9f7d8`](https://github.com/NixOS/nixpkgs/commit/d4664f1234f9b93732017d569fa74afb99f9f7d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d4664f1234f9b93732017d569fa74afb99f9f7d8..pull/520759/head))
Merge: [`9d8b9b49363224e0ce083951ef0fac17e98ae315`](https://github.com/NixOS/nixpkgs/commit/9d8b9b49363224e0ce083951ef0fac17e98ae315)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/26209296504

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520759-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/d9v814hirz86spxyf7r8x5gz4lqccm22-i3lock-fancy-rapid-unstable-2021-04-21 \
  /nix/store/shl6nb2vgfg1k5l6fryihas04v8kck9b-i3lock-2.15 \
  /nix/store/xpbw8n65ikzmm67vk9rns7ahkdys8zkn-i3lock-2.15-debug
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520759-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/vj1cbvl0l69qhr9hmk7igq5nwndhabyr-i3lock-2.15 \
  /nix/store/7rs23wr6bin21q0gj6vc7zqn7gh5nsvm-i3lock-fancy-rapid-unstable-2021-04-21 \
  /nix/store/y8isp4pqmgb1xvcsv3r1qwhllcvppiqp-i3lock-2.15-debug
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520759-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/q9z45cfchbmasdrn4xh4pfxrwa52hlkg-i3lock-2.15
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520759-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/iy3sj0s0sv698m5cgrbb255f2hf5xrip-i3lock-2.15
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- i3lock
- i3lock-fancy-rapid
- i3lock.debug

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- i3lock
- i3lock-fancy-rapid
- i3lock.debug

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- i3lock

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- i3lock
