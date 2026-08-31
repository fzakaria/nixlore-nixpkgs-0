From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt: 2.5.0 -> 2.6.0
Date: Mon, 31 Aug 2026 19:15:45 +0000
Message-ID: <558500.c5483251404@nixpkgs.nixlore.dev>
In-Reply-To: <558500@nixpkgs.nixlore.dev>
References: <558500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558500#issuecomment-5483251404
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 558500 -a nixfmt-tree.tests -a treefmt.tests`
Commit: [`0da5a7f649f910a6d26c8cfb521d20c0b05348f0`](https://github.com/NixOS/nixpkgs/commit/0da5a7f649f910a6d26c8cfb521d20c0b05348f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0da5a7f649f910a6d26c8cfb521d20c0b05348f0..pull/558500/head))
Merge: [`aaf265775322a106d507198a072efc863de2d6da`](https://github.com/NixOS/nixpkgs/commit/aaf265775322a106d507198a072efc863de2d6da)

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/33429102493/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- nixfmt-tree
- nixfmt-tree.tests.simple
- treefmt
- treefmt.tests.buildConfigEmpty
- treefmt.tests.buildConfigExample
- treefmt.tests.buildConfigModules
- treefmt.tests.nixfmtExampleCheckFails
- treefmt.tests.nixfmtExampleCheckPasses
- treefmt.tests.runNixfmtExample

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- nixfmt-tree
- nixfmt-tree.tests.simple
- treefmt
- treefmt.tests.buildConfigEmpty
- treefmt.tests.buildConfigExample
- treefmt.tests.buildConfigModules
- treefmt.tests.nixfmtExampleCheckFails
- treefmt.tests.nixfmtExampleCheckPasses
- treefmt.tests.runNixfmtExample

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- treefmt.tests.buildConfigEmpty
- treefmt.tests.buildConfigExample
- treefmt.tests.buildConfigModules

  :white_check_mark: 6 packages built:

- nixfmt-tree
- nixfmt-tree.tests.simple
- treefmt
- treefmt.tests.nixfmtExampleCheckFails
- treefmt.tests.nixfmtExampleCheckPasses
- treefmt.tests.runNixfmtExample

---

EDIT: darwin failures are expected; those three tests are not byte-reproducible on darwin (we need to get around to fixing that or disabling them on darwin).
