From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ty: reapply 0.0.85 update, fix nixos-test-driver
Date: Fri, 09 Oct 2026 09:43:22 +0000
Message-ID: <572046.c6078428839@nixpkgs.nixlore.dev>
In-Reply-To: <572046@nixpkgs.nixlore.dev>
References: <572046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572046#issuecomment-6078428839
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572046`
Commit: `a77355c2989c3e4912617fc339aad0823b822e0a`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 9 packages built:

- vscode-extensions.astral-sh.ty
- ty
- python314Packages.ty
- nixos-test-driver
- python313Packages.ty
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- tests.testers.nixosTest-example
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-linux`

  ⏩ 2 packages blacklisted:

- tests.nixos-functions.nixos-test
- nixos-install-tools

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 9 packages built:

- python314Packages.ty
- python313Packages.ty
- vscode-extensions.astral-sh.ty
- nixos-test-driver
- ty
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-darwin`

  ✅ 5 packages built:

- ty
- python314Packages.ty
- python313Packages.ty
- vscode-extensions.astral-sh.ty
- nixos-test-driver
