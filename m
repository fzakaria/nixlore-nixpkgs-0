From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: 0.4.6 -> 0.4.10
Date: Sat, 05 Sep 2026 07:01:35 +0000
Message-ID: <554205.c5550143093@nixpkgs.nixlore.dev>
In-Reply-To: <554205@nixpkgs.nixlore.dev>
References: <554205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554205#issuecomment-5550143093
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 554205`
Commit: [`b210316d17337f9fa1aa7fc9a0cc022dbdfc7f1c`](https://github.com/NixOS/nixpkgs/commit/b210316d17337f9fa1aa7fc9a0cc022dbdfc7f1c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b210316d17337f9fa1aa7fc9a0cc022dbdfc7f1c..pull/554205/head))
Merge: [`2274ff0482f73b722a21119507e2bc5cc0fd6e2b`](https://github.com/NixOS/nixpkgs/commit/2274ff0482f73b722a21119507e2bc5cc0fd6e2b)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/33950288341/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/sbcarr0na7dmfdmd93c6pbxcrmwlnbja-fresh-0.4.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/l399iq1mpcsqpdmysz4fc9yszmxlnvqj-fresh-0.4.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/s0qs11f4yq2pvs1qfxvqj88d5495lybq-fresh-0.4.10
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
