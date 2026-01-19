From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: add missing runtime dependencies
Date: Mon, 19 Jan 2026 14:44:57 +0000
Message-ID: <474676.c3768682144@nixpkgs.nixlore.dev>
In-Reply-To: <474676@nixpkgs.nixlore.dev>
References: <474676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474676#issuecomment-3768682144
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 474676 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `31ceb42c573a8a51d77f87f25e2847c7f8c07d82`

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- haskellPackages.dataframe-hasktorch
- haskellPackages.dataframe-hasktorch.doc
- haskellPackages.hasktorch-zoo
- haskellPackages.hasktorch-zoo.doc
- haskellPackages.ihaskell-dataframe
- haskellPackages.ihaskell-dataframe.doc
- ocamlPackages.torch
- ocamlPackages_latest.torch

  :white_check_mark: 8 packages built:

- haskellPackages.hasktorch
- haskellPackages.hasktorch.doc
- haskellPackages.libtorch-ffi
- haskellPackages.libtorch-ffi.doc
- in-formant
- libtorch-bin
- libtorch-bin.dev
- nixpkgs-manual

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nixpkgs-manual
