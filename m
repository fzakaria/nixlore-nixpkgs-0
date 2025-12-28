From: "collinarnett" <collinarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: add missing runtime dependencies
Date: Sun, 28 Dec 2025 00:24:34 +0000
Message-ID: <474676.c3694323472@nixpkgs.nixlore.dev>
In-Reply-To: <474676@nixpkgs.nixlore.dev>
References: <474676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474676#issuecomment-3694323472
X-GitHub-Login: collinarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --extra-nixpkgs-config '{ cudaSupport = true; }'`
Commit: `bd8c806f7fb8d89256729c3d058915af715bf3db`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- haskellPackages.hasktorch-zoo
- haskellPackages.hasktorch-zoo.doc
- ocamlPackages.torch

  :white_check_mark: 9 packages built:

- haskellPackages.dataframe-hasktorch
- haskellPackages.dataframe-hasktorch.doc
- haskellPackages.hasktorch
- haskellPackages.hasktorch.doc
- haskellPackages.libtorch-ffi
- haskellPackages.libtorch-ffi.doc
- in-formant
- libtorch-bin
- libtorch-bin.dev
