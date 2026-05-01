From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] grocy: fix vendorHash
Date: Fri, 01 May 2026 10:09:00 +0000
Message-ID: <515350.r4210799000@nixpkgs.nixlore.dev>
In-Reply-To: <515350@nixpkgs.nixlore.dev>
References: <515350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515350#pullrequestreview-4210799000
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with `nixpkgs-review-gha` to ensure other drvs in the store don't affect it this time.
nixpkgs-review-gha appears to only be able to run the tests on x86_64-linux.

## `nixpkgs-review` result for [#515350](https://github.com/NixOS/nixpkgs/pull/515350)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515350 -a grocy.tests`
Commit: [`01a4e14e5f6c13a21291a4768b45ef1bfa198ccb`](https://github.com/NixOS/nixpkgs/commit/01a4e14e5f6c13a21291a4768b45ef1bfa198ccb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01a4e14e5f6c13a21291a4768b45ef1bfa198ccb..pull/515350/head))
Merge: [`2de20b618c12c63e30c7504aac1c1af865999f91`](https://github.com/NixOS/nixpkgs/commit/2de20b618c12c63e30c7504aac1c1af865999f91)

Logs: https://github.com/diogotcorreia/nixpkgs-review-gha/actions/runs/25209592652

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- grocy
- grocy.tests.grocy

---
### `aarch64-linux`

  :x: 1 package failed to build:

- grocy.tests.grocy

  :white_check_mark: 1 package built:

- grocy

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- grocy.tests.grocy

  :white_check_mark: 1 package built:

- grocy

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- grocy.tests.grocy

  :white_check_mark: 1 package built:

- grocy
