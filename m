From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] dawarich: 1.3.1 -> 1.3.4
Date: Sat, 04 Apr 2026 03:26:25 +0000
Message-ID: <501785.c4186178443@nixpkgs.nixlore.dev>
In-Reply-To: <501785@nixpkgs.nixlore.dev>
References: <501785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501785#issuecomment-4186178443
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501785`
Commit: [`84a079943be4b1b0214b46acc02c843ce2a84e23`](https://github.com/NixOS/nixpkgs/commit/84a079943be4b1b0214b46acc02c843ce2a84e23) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/84a079943be4b1b0214b46acc02c843ce2a84e23..pull/501785/head))
Merge: [`1f9dc5becdc4ac6f916a4b3b76716cdbc1f6c229`](https://github.com/NixOS/nixpkgs/commit/1f9dc5becdc4ac6f916a4b3b76716cdbc1f6c229)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23970277992

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501785-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6zv9k3hfanqg9cr9nj518d2yi7dz68xc-dawarich-1.3.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501785-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lymf1adcw74i1xs37qb76mnrhj8jh6hp-dawarich-1.3.4
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- dawarich

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- dawarich

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
