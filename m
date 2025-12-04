From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inspec: 6.6.0 -> 7.0.95
Date: Thu, 04 Dec 2025 00:43:33 +0000
Message-ID: <467650.c3609422092@nixpkgs.nixlore.dev>
In-Reply-To: <467650@nixpkgs.nixlore.dev>
References: <467650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467650#issuecomment-3609422092
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467650  -a inspec.passthru.tests`
Commit: [`3cadb44d209c2138aac646cc7f39f3b890252ce5`](https://github.com/NixOS/nixpkgs/commit/3cadb44d209c2138aac646cc7f39f3b890252ce5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3cadb44d209c2138aac646cc7f39f3b890252ce5..pull/467650/head))
Merge: [`31dbb8ab866f541369f39a6b0d30d5971081f432`](https://github.com/NixOS/nixpkgs/commit/31dbb8ab866f541369f39a6b0d30d5971081f432)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19912857152

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467650-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5ra8vfjlgl7wy8plj5kza4khbqgmwsv7-inspec-7.0.95 \
  /nix/store/ig6qdpbg6s4mhmj9ks3rh8pbrqb2nkia-inspec-7.0.95-test-version
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467650-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fy00vmjxvlmbxsnjmldybw6l5mi4yn2w-inspec-7.0.95 \
  /nix/store/aal5b2qbcipyh9pvi3idbb55kjf0r071-inspec-7.0.95-test-version
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467650-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dsm33zhcpl03bxc8cmrv0s85lbdig84f-inspec-7.0.95 \
  /nix/store/i2f4bw84gwwpx90zxs28y9igxv1i1sqv-inspec-7.0.95-test-version
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467650-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/99c8vjf79jb85fcz9xzb9i5anizdan3j-inspec-7.0.95 \
  /nix/store/bmm6l1g0hhplb25gdb3wa0gb97mlxfly-inspec-7.0.95-test-version
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- inspec
- inspec.passthru.tests.version

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- inspec
- inspec.passthru.tests.version

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- inspec
- inspec.passthru.tests.version

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- inspec
- inspec.passthru.tests.version
