From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netcatty: init at 1.1.80; mosh-catty: init at 0.1.8
Date: Sun, 16 Aug 2026 12:11:56 +0000
Message-ID: <552952.c5307370751@nixpkgs.nixlore.dev>
In-Reply-To: <552952@nixpkgs.nixlore.dev>
References: <552952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552952#issuecomment-5307370751
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 552952`
Commit: [`654eee8458cce03f0ec98c5e30e33715eeffdc8f`](https://github.com/NixOS/nixpkgs/commit/654eee8458cce03f0ec98c5e30e33715eeffdc8f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/654eee8458cce03f0ec98c5e30e33715eeffdc8f..pull/552952/head))
Merge: [`e56bab2e81a4fe66049392834c679654478c9554`](https://github.com/NixOS/nixpkgs/commit/e56bab2e81a4fe66049392834c679654478c9554)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/31946125490/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/inaa6jmm1k3n8mr6pkpg2iaw2cpw4z9l-mosh-catty-0.1.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/6nphda9lvqkpgx0xw7xmq719gaa7kwkd-mosh-catty-0.1.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/sqnzqqd7vzfh5931g3gcyfffq4gkj2ra-mosh-catty-0.1.8
```
---
### `x86_64-linux`
:x: 1 package failed to build:

- netcatty
:white_check_mark: 1 package built:

- mosh-catty

---
### `aarch64-linux`
:x: 1 package failed to build:

- netcatty
:white_check_mark: 1 package built:

- mosh-catty

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- netcatty
:white_check_mark: 1 package built:

- mosh-catty
