From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] happy-coder: migrate to monorepo source
Date: Sat, 21 Feb 2026 03:13:30 +0000
Message-ID: <492656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492656
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- The `happy-cli` repo has been [archived](https://github.com/slopus/happy-cli) and merged into the main [happy monorepo](https://github.com/slopus/happy)
- Updates the derivation to build the CLI from the monorepo, handling yarn workspaces with nohoisted dependencies
- Includes a minor patch for a TypeScript type error on the current HEAD

## Test plan
- [x] `nix-build -A happy-coder` succeeds
- [x] `happy --help` works correctly
- [x] `happy --version` reports `0.14.0-0`
- [x] `happy-mcp --help` works correctly
- [x] `nix fmt` passes with no changes
- [x] Tested functionality on local system

---
GitHub: https://github.com/NixOS/nixpkgs/pull/492656
base-commit: 711c3f01b7a465c2a43a992e379d676b00bba5da
