From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-bisect-rustc: 0.6.8 -> 0.6.11
Date: Sun, 29 Mar 2026 00:33:27 +0000
Message-ID: <504482.c4149111236@nixpkgs.nixlore.dev>
In-Reply-To: <504482@nixpkgs.nixlore.dev>
References: <504482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504482#issuecomment-4149111236
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504482`
Commit: [`623ada32eee255716ba43eca26c95d8ccbaab30d`](https://github.com/NixOS/nixpkgs/commit/623ada32eee255716ba43eca26c95d8ccbaab30d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/623ada32eee255716ba43eca26c95d8ccbaab30d..pull/504482/head))
Merge: [`a1b715273ba2c723cc3f9db85ccaf168daf8e943`](https://github.com/NixOS/nixpkgs/commit/a1b715273ba2c723cc3f9db85ccaf168daf8e943)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23697578959

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504482-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yjs9m6hxhrb78f0zi1l8mkrfcg5qmn2f-cargo-bisect-rustc-0.6.11
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504482-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fl1r4yh93kvjs8f2bhvpsm654hdrzz2j-cargo-bisect-rustc-0.6.11
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504482-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qmx6fsbzyjmyg70l2qvpf847x3bhy2dm-cargo-bisect-rustc-0.6.11
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504482-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/agvqlsql3hns318qkchklgvpgniln0ap-cargo-bisect-rustc-0.6.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-bisect-rustc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-bisect-rustc

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cargo-bisect-rustc

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cargo-bisect-rustc
