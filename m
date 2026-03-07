From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eslint: 9.39.2 -> 10.0.3
Date: Sat, 07 Mar 2026 18:33:39 +0000
Message-ID: <497658.c4017082596@nixpkgs.nixlore.dev>
In-Reply-To: <497658@nixpkgs.nixlore.dev>
References: <497658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497658#issuecomment-4017082596
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497658`
Commit: [`c485dd8ae32d5123dd9ecb0e0eb91c26a680bab9`](https://github.com/NixOS/nixpkgs/commit/c485dd8ae32d5123dd9ecb0e0eb91c26a680bab9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c485dd8ae32d5123dd9ecb0e0eb91c26a680bab9..pull/497658/head))
Merge: [`499d9fc9bbdf4825a6b1bfb2fb88e9b41dc31d44`](https://github.com/NixOS/nixpkgs/commit/499d9fc9bbdf4825a6b1bfb2fb88e9b41dc31d44)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22804591099

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497658-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jb9g42is90y863jgz664pfqxa6zcq9wg-eslint-10.0.3 \
  /nix/store/4cmxa57k9axbfj2nahyv3299vf65f8bc-nixpkgs-manual-26.05
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497658-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rr6dh4nd221qnhy2ys8h8r39masdgya8-eslint-10.0.3 \
  /nix/store/kipxghqajxbxpjrvbkjckkk0nkj33406-nixpkgs-manual-26.05
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-497658-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1vywb5939mfyfki5qn1r8fdg6pnrpb4h-eslint-10.0.3 \
  /nix/store/scj6634m672dp8wy1hzvv57qsmzdahvk-nixpkgs-manual-26.05
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-497658-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vvpigf3h0n89fd6ldc9ckifqkziz8a1z-eslint-10.0.3 \
  /nix/store/4dddznas2aq2w9rfj4sdpdxbbx53pr5n-nixpkgs-manual-26.05
```
---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- eslint
- nixpkgs-manual

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- eslint
- nixpkgs-manual

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- eslint
- nixpkgs-manual

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- eslint
- nixpkgs-manual
