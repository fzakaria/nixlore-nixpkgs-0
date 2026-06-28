From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixVersions: drop nix_2_28 and nix_2_30
Date: Sun, 28 Jun 2026 23:07:29 +0000
Message-ID: <536372.c4827687063@nixpkgs.nixlore.dev>
In-Reply-To: <536372@nixpkgs.nixlore.dev>
References: <536372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536372#issuecomment-4827687063
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536372`
Commit: [`75f3bb55bed5c83b738e1df510963fbf48044025`](https://github.com/NixOS/nixpkgs/commit/75f3bb55bed5c83b738e1df510963fbf48044025) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/75f3bb55bed5c83b738e1df510963fbf48044025..pull/536372/head))
Merge: [`3c49bbacfbf50ceafa4e42d01687ac5a67265d98`](https://github.com/NixOS/nixpkgs/commit/3c49bbacfbf50ceafa4e42d01687ac5a67265d98)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/28334961643/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- lixPackageSets.lix_2_94.nix-serve-ng

  :white_check_mark: 11 packages built:

- extra-container
- haskellPackages.nix-serve-ng
- lixPackageSets.git.nix-serve-ng
- lixPackageSets.latest.nix-serve-ng (lixPackageSets.lix_2_95.nix-serve-ng, lixPackageSets.stable.nix-serve-ng)
- nickel
- nix-inspect
- nix-plugins
- nixos-container
- nixpkgs-manual
- nls
- tests.lib-tests

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 4 packages failed to build:

- haskellPackages.nix-serve-ng
- lixPackageSets.git.nix-serve-ng
- lixPackageSets.latest.nix-serve-ng (lixPackageSets.lix_2_95.nix-serve-ng, lixPackageSets.stable.nix-serve-ng)
- lixPackageSets.lix_2_94.nix-serve-ng

  :white_check_mark: 8 packages built:

- extra-container
- nickel
- nix-inspect
- nix-plugins
- nixos-container
- nixpkgs-manual
- nls
- tests.lib-tests

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- haskellPackages.nix-serve-ng
- lixPackageSets.git.nix-serve-ng
- lixPackageSets.latest.nix-serve-ng (lixPackageSets.lix_2_95.nix-serve-ng, lixPackageSets.stable.nix-serve-ng)
- lixPackageSets.lix_2_94.nix-serve-ng

  :white_check_mark: 6 packages built:

- nickel
- nix-inspect
- nix-plugins
- nixpkgs-manual
- nls
- tests.lib-tests

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- lixPackageSets.git.nix-serve-ng
- lixPackageSets.latest.nix-serve-ng (lixPackageSets.lix_2_95.nix-serve-ng, lixPackageSets.stable.nix-serve-ng)
- lixPackageSets.lix_2_94.nix-serve-ng

  :white_check_mark: 6 packages built:

- nickel
- nix-inspect
- nix-plugins
- nixpkgs-manual
- nls
- tests.lib-tests
