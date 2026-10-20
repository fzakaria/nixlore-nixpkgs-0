From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.89 -> 0.0.90
Date: Tue, 20 Oct 2026 18:36:40 +0000
Message-ID: <576480.c6298345913@nixpkgs.nixlore.dev>
In-Reply-To: <576480@nixpkgs.nixlore.dev>
References: <576480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576480#issuecomment-6298345913
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576480`
Commit: `a5526a2506bf266f336f3761b8c4af6c0ac7e790`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 9 packages built:

- nixos-test-driver
- python313Packages.ty
- python314Packages.ty
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- ty
- vscode-extensions.astral-sh.ty
- tests.trivial-builders.references

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 9 packages built:

- nixos-test-driver
- python313Packages.ty
- python314Packages.ty
- tests.testers.lycheeLinkCheck.network
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- ty
- vscode-extensions.astral-sh.ty

---
### `aarch64-darwin`

  ✅ 5 packages built:

- python314Packages.ty
- ty
- vscode-extensions.astral-sh.ty
- python313Packages.ty
- nixos-test-driver
