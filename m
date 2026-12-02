From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bettbox: init at 1.20.3
Date: Wed, 02 Dec 2026 12:37:48 +0000
Message-ID: <555131.c7345627171@nixpkgs.nixlore.dev>
In-Reply-To: <555131@nixpkgs.nixlore.dev>
References: <555131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555131#issuecomment-7345627171
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 555131`
Commit: [`d6ea1c29bbbca76e74af13c724dcf6b25532cbae`](https://github.com/NixOS/nixpkgs/commit/d6ea1c29bbbca76e74af13c724dcf6b25532cbae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d6ea1c29bbbca76e74af13c724dcf6b25532cbae..pull/555131/head))
Merge: [`b22938bc8b67ed3f3cd81e801e8a92c61784575b`](https://github.com/NixOS/nixpkgs/commit/b22938bc8b67ed3f3cd81e801e8a92c61784575b)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/46881250300/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/7l8w4nr96z8ywv5sanavg5drgvmbr8s6-bettbox-1.20.3-pubcache \
  /nix/store/ki0gmw7zs7yq34v6844dzqmzc61fxsr9-bettbox-1.20.3-debug \
  /nix/store/4bjh4c92kii5pcpi86vwqqiaw703vyd3-bettbox-1.20.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/gb1jgnwhgllaiqgzbf3m4hm75gkbjdlq-bettbox-1.20.3-debug \
  /nix/store/60s57ydp4wl1g5laj2vxaq3p0a7migz5-bettbox-1.20.3-pubcache \
  /nix/store/0l07rhbjaa4mc8rrdma7x9jigq45b4ck-bettbox-1.20.3
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- bettbox

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- bettbox
