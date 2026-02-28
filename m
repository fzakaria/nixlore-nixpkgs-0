From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] mailpit: fix build on aarch64-linux
Date: Sat, 28 Feb 2026 08:01:58 +0000
Message-ID: <495123.c3976629662@nixpkgs.nixlore.dev>
In-Reply-To: <495123@nixpkgs.nixlore.dev>
References: <495123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495123#issuecomment-3976629662
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495123 --package mailpit --package mailpit.passthru.tests`
Commit: [`5a8c4d785a0f9a8d956a2af8b4657d77af90c68d`](https://github.com/NixOS/nixpkgs/commit/5a8c4d785a0f9a8d956a2af8b4657d77af90c68d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a8c4d785a0f9a8d956a2af8b4657d77af90c68d..pull/495123/head))
Merge: [`3e57672e3c238664238e9a423cf2f15d736e76b1`](https://github.com/NixOS/nixpkgs/commit/3e57672e3c238664238e9a423cf2f15d736e76b1)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/22516554134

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
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mailpit.passthru.tests.mailpit

  :white_check_mark: 2 packages built:

- mailpit
- mailpit.passthru.tests.version

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mailpit.passthru.tests.mailpit

  :white_check_mark: 2 packages built:

- mailpit
- mailpit.passthru.tests.version
