From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mailpit: fix build on aarch64-linux
Date: Mon, 16 Feb 2026 04:43:25 +0000
Message-ID: <486143.c3906399652@nixpkgs.nixlore.dev>
In-Reply-To: <486143@nixpkgs.nixlore.dev>
References: <486143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486143#issuecomment-3906399652
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 486143 --package mailpit --package mailpit.passthru.tests`
Commit: [`d648f4b35251e9004f4a937fffd1fb7dcc0bf00b`](https://github.com/NixOS/nixpkgs/commit/d648f4b35251e9004f4a937fffd1fb7dcc0bf00b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d648f4b35251e9004f4a937fffd1fb7dcc0bf00b..pull/486143/head))
Merge: [`59d29aeb98a6b710018a3454454ab3e971cc74da`](https://github.com/NixOS/nixpkgs/commit/59d29aeb98a6b710018a3454454ab3e971cc74da)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/22050130778

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- mailpit
- mailpit.passthru.tests.mailpit
- mailpit.passthru.tests.version

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- mailpit
- mailpit.passthru.tests.mailpit
- mailpit.passthru.tests.version

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mailpit.passthru.tests.mailpit

  :white_check_mark: 2 packages built:

- mailpit
- mailpit.passthru.tests.version

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mailpit.passthru.tests.mailpit

  :white_check_mark: 2 packages built:

- mailpit
- mailpit.passthru.tests.version
