From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt.withConfig: add `check` function
Date: Tue, 09 Jun 2026 06:47:36 +0000
Message-ID: <529783.c4656902109@nixpkgs.nixlore.dev>
In-Reply-To: <529783@nixpkgs.nixlore.dev>
References: <529783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529783#issuecomment-4656902109
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`04076f7`](https://github.com/Defelo/nixpkgs-review-gha/commit/04076f7df04b66831d730e9cb4f24e1664b6cb76))

Command: `nixpkgs-review pr 529783 -a treefmt.tests`
Commit: [`134bfa753c5e0e7ba953eecf8fd3bc3046a6326a`](https://github.com/NixOS/nixpkgs/commit/134bfa753c5e0e7ba953eecf8fd3bc3046a6326a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/134bfa753c5e0e7ba953eecf8fd3bc3046a6326a..pull/529783/head))
Merge: [`d0019bb8cb712bc0a287e2b056d89546954a37e7`](https://github.com/NixOS/nixpkgs/commit/d0019bb8cb712bc0a287e2b056d89546954a37e7)

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/27188738818

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- nixpkgs-manual
- treefmt.tests.buildConfigEmpty
- treefmt.tests.buildConfigExample
- treefmt.tests.buildConfigModules
- treefmt.tests.nixfmtExampleCheckFails
- treefmt.tests.nixfmtExampleCheckPasses
- treefmt.tests.runNixfmtExample

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- nixpkgs-manual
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

  :white_check_mark: 4 packages built:

- nixpkgs-manual
- treefmt.tests.nixfmtExampleCheckFails
- treefmt.tests.nixfmtExampleCheckPasses
- treefmt.tests.runNixfmtExample

EDIT: `treefmt.tests.buildConfigEmpty`, `treefmt.tests.buildConfigExample`, `treefmt.tests.buildConfigModules` darwin failures are unrelated to this PR.
