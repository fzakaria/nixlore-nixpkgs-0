From: "czxtm" <czxtm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bun: 1.3.13 -> 1.3.14
Date: Wed, 01 Jul 2026 01:32:46 +0000
Message-ID: <537255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537255
X-GitHub-Login: czxtm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates bun from 1.3.13 to 1.3.14.

Changelog: https://bun.sh/blog/bun-v1.3.14

## Things done

- Built on platform:
  - [x] aarch64-darwin
- Refreshed release hashes for all four platforms (aarch64-darwin, aarch64-linux, x86_64-darwin, x86_64-linux); each `passthru.sources.<platform>` fixed-output derivation builds successfully.
- [x] Tested basic functionality: `./result/bin/bun --version` prints `1.3.14`.
- [x] Follows the automation/AI policy.

## Disclosure

This change was prepared with assistance from Fugu in the Oh My Pi agent harness. The primary model name and version identifier exposed by the harness is `sakana/fugu`. The version bump and hashes were reviewed and verified by building the package and all per-platform source derivations. The commit carries the required `Assisted-by:` trailer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/537255
base-commit: fd1d19df900c7dbcb320df684cb7813c033a1aed
