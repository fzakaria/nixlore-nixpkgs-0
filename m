From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copybara: enable strictDeps, __structuredAttrs
Date: Tue, 27 Oct 2026 23:30:56 +0000
Message-ID: <579842.c6456171178@nixpkgs.nixlore.dev>
In-Reply-To: <579842@nixpkgs.nixlore.dev>
References: <579842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579842#issuecomment-6456171178
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 579842`
Commit: [`a53fe53bff1e2561f0a32ea5a63caf0dccbf892c`](https://github.com/NixOS/nixpkgs/commit/a53fe53bff1e2561f0a32ea5a63caf0dccbf892c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a53fe53bff1e2561f0a32ea5a63caf0dccbf892c..pull/579842/head))
Merge: [`69163a29c38ec561de24b1f5d949a31a62f535b8`](https://github.com/NixOS/nixpkgs/commit/69163a29c38ec561de24b1f5d949a31a62f535b8)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/40602111255/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/6m6vhmv8bhqjc2hdjby42qxpjrrl7k1j-copybara-20261026
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/p7zphrbzsz63axlp76jqsvmmxml0kbla-copybara-20261026
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/70zi0anmgdjkn6h1fg9q34za6nc0p2l0-copybara-20261026
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- copybara

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- copybara

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- copybara
