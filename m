From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.98 -> 0.0.99
Date: Sat, 07 Nov 2026 00:06:16 +0000
Message-ID: <584167.c6699247361@nixpkgs.nixlore.dev>
In-Reply-To: <584167@nixpkgs.nixlore.dev>
References: <584167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584167#issuecomment-6699247361
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584167`
Commit: `3686e83d3c6d949227e14ffd7f0dc7edc392cc33`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 9 packages built:

- vscode-extensions.astral-sh.ty
- ty
- python313Packages.ty
- python314Packages.ty
- nixos-test-driver
- tests.trivial-builders.references
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 9 packages built:

- python314Packages.ty
- python313Packages.ty
- ty
- vscode-extensions.astral-sh.ty
- nixos-test-driver
- tests.trivial-builders.references
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-darwin`

  ✅ 5 packages built:

- python313Packages.ty
- ty
- python314Packages.ty
- vscode-extensions.astral-sh.ty
- nixos-test-driver
