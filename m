From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runitor: modernize
Date: Thu, 20 Aug 2026 04:56:23 +0000
Message-ID: <554568.c5351545858@nixpkgs.nixlore.dev>
In-Reply-To: <554568@nixpkgs.nixlore.dev>
References: <554568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554568#issuecomment-5351545858
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 554568`
Commit: [`ea98d1a37e6b68afd58022e6f71afb7ba2af7af5`](https://github.com/NixOS/nixpkgs/commit/ea98d1a37e6b68afd58022e6f71afb7ba2af7af5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea98d1a37e6b68afd58022e6f71afb7ba2af7af5..pull/554568/head))
Merge: [`8712ee09135759a7f8899491c7ae52ac6215d7cf`](https://github.com/NixOS/nixpkgs/commit/8712ee09135759a7f8899491c7ae52ac6215d7cf)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/32332478121/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/0p9dn8dxfghyj1c9i6gjqhjcxdq9zyrj-runitor-1.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/wr6zs4kynfm88yxc8vd1hsg15s3darkp-runitor-1.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/wyq7f1gdwvzkzrlr2v8zlbfxzqihmycs-runitor-1.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- runitor

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- runitor

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- runitor
