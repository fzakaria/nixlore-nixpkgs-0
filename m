From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] treefmt: 2.5.0 -> 2.6.0
Date: Mon, 31 Aug 2026 20:09:35 +0000
Message-ID: <558512.c5483900303@nixpkgs.nixlore.dev>
In-Reply-To: <558512@nixpkgs.nixlore.dev>
References: <558512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558512#issuecomment-5483900303
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 558512 -a nixfmt-tree.tests -a treefmt.tests`
Commit: [`63dcb60c61ede1e51c1d24b9ad21b83b5d16519e`](https://github.com/NixOS/nixpkgs/commit/63dcb60c61ede1e51c1d24b9ad21b83b5d16519e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/63dcb60c61ede1e51c1d24b9ad21b83b5d16519e..pull/558512/head))
Merge: [`a938b0b85f5df623d162239b4b365e3bd374898f`](https://github.com/NixOS/nixpkgs/commit/a938b0b85f5df623d162239b4b365e3bd374898f)

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/33433552462/attempts/1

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
### `x86_64-darwin` (sandbox = relaxed)

  :x: 9 packages failed to build:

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
