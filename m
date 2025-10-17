From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.holistic-trace-analysis: fix tests on Darwin
Date: Fri, 17 Oct 2025 03:59:16 +0000
Message-ID: <452716.c3413751991@nixpkgs.nixlore.dev>
In-Reply-To: <452716@nixpkgs.nixlore.dev>
References: <452716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452716#issuecomment-3413751991
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452716`
Commit: [`d889ccb73fec797643c69ba613a148102b4548ea`](https://github.com/NixOS/nixpkgs/commit/d889ccb73fec797643c69ba613a148102b4548ea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d889ccb73fec797643c69ba613a148102b4548ea..pull/452716/head))
Merge: [`2584bd5d502d251e323895d4bb6d4df0f0ead59a`](https://github.com/NixOS/nixpkgs/commit/2584bd5d502d251e323895d4bb6d4df0f0ead59a)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18581095499

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python312Packages.holistic-trace-analysis
- python312Packages.holistic-trace-analysis.dist
- python313Packages.holistic-trace-analysis
- python313Packages.holistic-trace-analysis.dist
- tests.pkgs-lib

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python312Packages.holistic-trace-analysis
- python312Packages.holistic-trace-analysis.dist
- python313Packages.holistic-trace-analysis
- python313Packages.holistic-trace-analysis.dist
- tests.pkgs-lib

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.holistic-trace-analysis
- python312Packages.holistic-trace-analysis.dist
- python313Packages.holistic-trace-analysis
- python313Packages.holistic-trace-analysis.dist

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- python312Packages.holistic-trace-analysis
- python312Packages.holistic-trace-analysis.dist
- python313Packages.holistic-trace-analysis
- python313Packages.holistic-trace-analysis.dist
- tests.pkgs-lib
