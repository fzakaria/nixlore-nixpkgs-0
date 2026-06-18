From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: 0.3.10 -> 0.4.1
Date: Thu, 18 Jun 2026 00:18:17 +0000
Message-ID: <532786.c4736679913@nixpkgs.nixlore.dev>
In-Reply-To: <532786@nixpkgs.nixlore.dev>
References: <532786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532786#issuecomment-4736679913
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 532786`
Commit: [`6653d1dc2edd790ab0178624b9fd657f41446564`](https://github.com/NixOS/nixpkgs/commit/6653d1dc2edd790ab0178624b9fd657f41446564) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6653d1dc2edd790ab0178624b9fd657f41446564..pull/532786/head))
Merge: [`dbcc7cb352f0478f7575689291f14b9adcaf7313`](https://github.com/NixOS/nixpkgs/commit/dbcc7cb352f0478f7575689291f14b9adcaf7313)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/27727404224/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/4winz84k9h929bqr55gf9nbjl3vyjrg4-fresh-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/v824kqq7yx51spfm1npnlljfijjx5rq6-fresh-0.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/rq7n7sdsb62lxz2a5fg6cfqvp4h3lc19-fresh-0.4.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- fresh-editor

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- fresh-editor

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- fresh-editor
