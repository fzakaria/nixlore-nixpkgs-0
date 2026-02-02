From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.klayout: 0.30.4.post1 -> 0.30.5
Date: Mon, 02 Feb 2026 17:04:26 +0000
Message-ID: <482632.c3836520546@nixpkgs.nixlore.dev>
In-Reply-To: <482632@nixpkgs.nixlore.dev>
References: <482632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482632#issuecomment-3836520546
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#482632](https://github.com/NixOS/nixpkgs/pull/482632)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482632`
Commit: [`2254cebce8605705f56f7cb5e0cd6c6fc2db17ef`](https://github.com/NixOS/nixpkgs/commit/2254cebce8605705f56f7cb5e0cd6c6fc2db17ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2254cebce8605705f56f7cb5e0cd6c6fc2db17ef..pull/482632/head))
Merge: [`df99bc6d6b2e91ba80045e4bfc4efd727f0d8bd0`](https://github.com/NixOS/nixpkgs/commit/df99bc6d6b2e91ba80045e4bfc4efd727f0d8bd0)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/21583492587

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- lctime
- lctime.dist
- librelane
- librelane.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.kfactory
- python313Packages.kfactory.dist
- python313Packages.klayout
- python313Packages.klayout.dist
- python314Packages.klayout
- python314Packages.klayout.dist

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- lctime
- lctime.dist
- librelane
- librelane.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.kfactory
- python313Packages.kfactory.dist
- python313Packages.klayout
- python313Packages.klayout.dist
- python314Packages.klayout
- python314Packages.klayout.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- lctime
- lctime.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist

  :white_check_mark: 6 packages built:

- python313Packages.kfactory
- python313Packages.kfactory.dist
- python313Packages.klayout
- python313Packages.klayout.dist
- python314Packages.klayout
- python314Packages.klayout.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- lctime
- lctime.dist

  :white_check_mark: 8 packages built:

- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.kfactory
- python313Packages.kfactory.dist
- python313Packages.klayout
- python313Packages.klayout.dist
- python314Packages.klayout
- python314Packages.klayout.dist

I feel like `lctime` is not because of your changes.
However `python313Packages.gdsfactory` not building is quite strange since it builds here https://github.com/NixOS/nixpkgs/pull/485393

Logs : [x86_64-darwin](https://productionresultssa4.blob.core.windows.net/actions-results/7808a5b2-30f4-4f8d-b339-a2b571b3fc5d/workflow-job-run-783db7ba-f449-539b-b6c1-9f3a08fd9a12/logs/job/job-logs.txt?rsct=text%2Fplain&se=2026-02-02T16%3A58%3A42Z&sig=N9qjvpMo6tnzASHmSNSXPYvRghdQ1CmAeAq3OcSOHU8%3D&ske=2026-02-02T19%3A20%3A45Z&skoid=ca7593d4-ee42-46cd-af88-8b886a2f84eb&sks=b&skt=2026-02-02T15%3A20%3A45Z&sktid=398a6654-997b-47e9-b12b-9515b896b4de&skv=2025-11-05&sp=r&spr=https&sr=b&st=2026-02-02T16%3A48%3A37Z&sv=2025-11-05)
