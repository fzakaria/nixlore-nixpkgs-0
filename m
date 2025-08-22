From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.05] radicle-node: use canonical release reference, add updateScript, modernize, adopt
Date: Fri, 22 Aug 2025 22:44:13 +0000
Message-ID: <435999.c3215866951@nixpkgs.nixlore.dev>
In-Reply-To: <435999@nixpkgs.nixlore.dev>
References: <435999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435999#issuecomment-3215866951
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435999 -a radicle-node.tests`
Commit: [`39a8c2c00347f8c853bf1d0a73ac4f2606fa6036`](https://github.com/NixOS/nixpkgs/commit/39a8c2c00347f8c853bf1d0a73ac4f2606fa6036) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/39a8c2c00347f8c853bf1d0a73ac4f2606fa6036..pull/435999/head))
Merge: [`1c3b101a016b27026fbba112320834825bafe18a`](https://github.com/NixOS/nixpkgs/commit/1c3b101a016b27026fbba112320834825bafe18a)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17166964973

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- radicle-node
- radicle-node.tests.basic
- radicle-node.tests.nixos-build.checkConfig-failure
- radicle-node.tests.nixos-build.checkConfig-success
- radicle-tui

  :grey_question: 1 package not supported by the current system:

- radicle-node.tests.nixos-run

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- radicle-node
- radicle-node.tests.basic
- radicle-node.tests.nixos-build.checkConfig-failure
- radicle-node.tests.nixos-build.checkConfig-success
- radicle-tui

  :grey_question: 1 package not supported by the current system:

- radicle-node.tests.nixos-run

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- radicle-node
- radicle-node.tests.basic
- radicle-node.tests.nixos-build.checkConfig-failure
- radicle-tui

  :x: 1 package still failing to build (also failed on release-25.05):

- radicle-node.tests.nixos-build.checkConfig-success

  :grey_question: 1 package not supported by the current system:

- radicle-node.tests.nixos-run

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- radicle-node
- radicle-node.tests.basic
- radicle-node.tests.nixos-build.checkConfig-failure
- radicle-tui

  :x: 1 package still failing to build (also failed on release-25.05):

- radicle-node.tests.nixos-build.checkConfig-success

  :grey_question: 1 package not supported by the current system:

- radicle-node.tests.nixos-run
