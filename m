From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsv: remove perl deps; adopted
Date: Sat, 31 Jan 2026 03:18:03 +0000
Message-ID: <485539.c3827322218@nixpkgs.nixlore.dev>
In-Reply-To: <485539@nixpkgs.nixlore.dev>
References: <485539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485539#issuecomment-3827322218
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#485539](https://github.com/NixOS/nixpkgs/pull/485539)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485539`
Commit: [`f5addc0c4b0c032e2aa6aecd08678a78c8e3ecf3`](https://github.com/NixOS/nixpkgs/commit/f5addc0c4b0c032e2aa6aecd08678a78c8e3ecf3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5addc0c4b0c032e2aa6aecd08678a78c8e3ecf3..pull/485539/head))
Merge: [`5d5ab7e3f2056f480f3dfa99b0c80a7749c5da10`](https://github.com/NixOS/nixpkgs/commit/5d5ab7e3f2056f480f3dfa99b0c80a7749c5da10)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/21537618092

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485539-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/d8pspasppgx29dyx12lmri6vsz26h02l-zsv-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485539-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/0a1i85ymkmh2yd3nh7zf8bjplxai291s-zsv-1.3.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-485539-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/8kqdgkz3d5bdzdf3174iilzdi4hyxr5d-zsv-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-485539-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/qi02qibckf7rdfvawskk59xmn67yri8i-zsv-1.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zsv

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zsv

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- zsv

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- zsv
