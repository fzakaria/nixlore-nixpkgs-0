From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devin-cli: 3000.4.25 -> 3000.6.2
Date: Fri, 28 Aug 2026 13:47:50 +0000
Message-ID: <557352.c5453306309@nixpkgs.nixlore.dev>
In-Reply-To: <557352@nixpkgs.nixlore.dev>
References: <557352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557352#issuecomment-5453306309
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 557352`
Commit: [`598291a1ee4188f6636d8397d22ac4ab00aaba2d`](https://github.com/NixOS/nixpkgs/commit/598291a1ee4188f6636d8397d22ac4ab00aaba2d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/598291a1ee4188f6636d8397d22ac4ab00aaba2d..pull/557352/head))
Merge: [`5ac764e950e13d8130c8132b2e53aec67ef2ca6d`](https://github.com/NixOS/nixpkgs/commit/5ac764e950e13d8130c8132b2e53aec67ef2ca6d)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/33176671131/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/aajbhvbmdspgnjfw713f9nj9946db805-devin-cli-3000.6.2-doc \
  /nix/store/girh7iziqdx17c0vgr48i51m1nrrik6r-devin-cli-3000.6.2 \
  /nix/store/djzlwfb79p10627yjr3cdccpbfkg235w-devin-cli-3000.6.2-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/pmgg42mi48sas84xi2n9kqf24jlqifil-devin-cli-3000.6.2-doc \
  /nix/store/1hnqigp44lbf5w2z3k5bbbwavrqnh4xk-devin-cli-3000.6.2-man \
  /nix/store/30n0myxd57aq8lwc2lrr8y8fqxwbr6r8-devin-cli-3000.6.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/1cvw7fn8j8gfz4dka3jrivbhc6hl3zgx-devin-cli-3000.6.2-man \
  /nix/store/3vdcn2kpnbprcf3ryzh54hnylqw0gpbh-devin-cli-3000.6.2 \
  /nix/store/msqri9s7h185k9h6xa0vc47iyg5k71xq-devin-cli-3000.6.2-doc
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- devin-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- devin-cli

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- devin-cli
