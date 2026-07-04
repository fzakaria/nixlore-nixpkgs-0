From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moyu: init at 0.15.1
Date: Sat, 04 Jul 2026 10:36:24 +0000
Message-ID: <538321.c4881636505@nixpkgs.nixlore.dev>
In-Reply-To: <538321@nixpkgs.nixlore.dev>
References: <538321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538321#issuecomment-4881636505
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 538321`
Commit: [`8a6c4aa62fc83913f3cca1db336a98d48a8850f1`](https://github.com/NixOS/nixpkgs/commit/8a6c4aa62fc83913f3cca1db336a98d48a8850f1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8a6c4aa62fc83913f3cca1db336a98d48a8850f1..pull/538321/head))
Merge: [`bc855461355f8d85711bc3c0f52739f885f8f840`](https://github.com/NixOS/nixpkgs/commit/bc855461355f8d85711bc3c0f52739f885f8f840)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/28703291241/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/wbgsr2w4nlzc9npdysd5fz42lk31wx8c-moyu-0.15.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/rpdb9g30l3rqxwwlli3hyivzp909bckl-moyu-0.15.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- moyu

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- moyu

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
