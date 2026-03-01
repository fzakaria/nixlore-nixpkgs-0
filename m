From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparkle: re-init at 1.26.2
Date: Sun, 01 Mar 2026 12:01:44 +0000
Message-ID: <485640.c3979832435@nixpkgs.nixlore.dev>
In-Reply-To: <485640@nixpkgs.nixlore.dev>
References: <485640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485640#issuecomment-3979832435
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#485640](https://github.com/NixOS/nixpkgs/pull/485640)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485640`
Commit: [`906d5e8e73744d6ee3caba1903dbb57cfa28f855`](https://github.com/NixOS/nixpkgs/commit/906d5e8e73744d6ee3caba1903dbb57cfa28f855) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/906d5e8e73744d6ee3caba1903dbb57cfa28f855..pull/485640/head))
Merge: [`be611b8cb6afbfa26261b0aa3f3164900cb7bd84`](https://github.com/NixOS/nixpkgs/commit/be611b8cb6afbfa26261b0aa3f3164900cb7bd84)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/22542902785

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485640-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/h5sfnpja3zlnilrl4n23rrqn5jgr3cjh-sparkle-1.26.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485640-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/j0di4nl0ix2655al6ivyq8syz89qk0xh-sparkle-1.26.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sparkle

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sparkle

---

I find that `ASN.mmdb` is not added to the built-in rule set files (although this does not affect usage)
