From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] isabelle: 2025-2 -> 2026
Date: Wed, 28 Oct 2026 16:13:33 +0000
Message-ID: <579996.c6474274474@nixpkgs.nixlore.dev>
In-Reply-To: <579996@nixpkgs.nixlore.dev>
References: <579996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579996#issuecomment-6474274474
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 579996 -a isabelle-components.isabelle-linter.tests --build-args='-j1'`
Commit: [`a7c9560406798e4e2db0082426c4a52f86be5a4a`](https://github.com/NixOS/nixpkgs/commit/a7c9560406798e4e2db0082426c4a52f86be5a4a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a7c9560406798e4e2db0082426c4a52f86be5a4a..pull/579996/head))
Merge: [`6412b41fd30e948f9685a52c849c719938112b1d`](https://github.com/NixOS/nixpkgs/commit/6412b41fd30e948f9685a52c849c719938112b1d)

Triggered by @jvanbruegge (1529052)
Logs: https://github.com/jvanbruegge/nixpkgs-review-gha/actions/runs/40715042595/attempts/1

---
### `x86_64-linux`
:white_check_mark: 1 test built:

- isabelle-components.isabelle-linter.tests.linter
:white_check_mark: 4 packages built:

- isabelle
- isabelle-components.isabelle-linter
- verit
- tlaps

---
### `aarch64-linux`
:white_check_mark: 1 test built:

- isabelle-components.isabelle-linter.tests.linter
:white_check_mark: 4 packages built:

- isabelle
- isabelle-components.isabelle-linter
- verit
- tlaps

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 4 packages failed to build:

- isabelle
- isabelle-components.isabelle-linter
- isabelle-components.isabelle-linter.tests.linter
- tlaps
:white_check_mark: 1 package built:

- verit
