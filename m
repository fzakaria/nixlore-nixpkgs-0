From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.93 -> 0.0.94
Date: Thu, 29 Oct 2026 00:40:32 +0000
Message-ID: <580263.c6484610265@nixpkgs.nixlore.dev>
In-Reply-To: <580263@nixpkgs.nixlore.dev>
References: <580263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580263#issuecomment-6484610265
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580263`
Commit: `d6f0132ded3a56595a6297a71ba0eda3dc47936b`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 9 packages built:

- python313Packages.ty
- ty
- vscode-extensions.astral-sh.ty
- python314Packages.ty
- nixos-test-driver
- tests.trivial-builders.references
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 9 packages built:

- ty
- vscode-extensions.astral-sh.ty
- python314Packages.ty
- python313Packages.ty
- nixos-test-driver
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-darwin`

  ✅ 5 packages built:

- python314Packages.ty
- vscode-extensions.astral-sh.ty
- ty
- python313Packages.ty
- nixos-test-driver
