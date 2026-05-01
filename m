From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt: use structuredAttrs instead of passAsFile in test
Date: Fri, 01 May 2026 22:57:24 +0000
Message-ID: <515389.c4362049277@nixpkgs.nixlore.dev>
In-Reply-To: <515389@nixpkgs.nixlore.dev>
References: <515389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515389#issuecomment-4362049277
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: I'm dumb and ran this against `nixfmt.tests` instead of `treefmt.tests`.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515389 -p nixfmt-tree.tests -p nixfmt.tests`
Commit: [`958259c3fb8c49db32ec3fa2711c06e8dbd57102`](https://github.com/NixOS/nixpkgs/commit/958259c3fb8c49db32ec3fa2711c06e8dbd57102) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/958259c3fb8c49db32ec3fa2711c06e8dbd57102..pull/515389/head))
Merge: [`28f6c8658f7c1847af44ace956fafb0b5065fde5`](https://github.com/NixOS/nixpkgs/commit/28f6c8658f7c1847af44ace956fafb0b5065fde5)

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/25236590778

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nixfmt-tree.tests.simple
- nixfmt.tests

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- nixfmt-tree.tests.simple
- nixfmt.tests

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- nixfmt-tree.tests.simple
- nixfmt.tests

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- nixfmt-tree.tests.simple
- nixfmt.tests
