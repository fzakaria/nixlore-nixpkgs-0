From: "ZStud" <ZStud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] reef: 0.2.0 -> 0.3.0
Date: Mon, 23 Feb 2026 21:55:31 +0000
Message-ID: <493460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493460
X-GitHub-Login: ZStud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Update reef from 0.2.0 to 0.3.0.

[reef](https://github.com/ZStud/reef) is a bash compatibility layer for fish shell.

### What's new in v0.3.0

- **Persistence modes** — `reef persist state` (exported vars persist via state file) and `reef persist full` (persistent bash coprocess, everything persists)
- **Confirm mode** — `reef confirm on` previews translations before executing
- **Library crate** — reef is now both a binary and a Rust library (`cargo add reef-shell`)
- 498 unit tests + 5 doc tests, zero clippy warnings

### Note

`hash` and `cargoHash` are set to `lib.fakeHash` — I don't have nix installed locally to compute the NAR hashes. Could a reviewer or ofborg fill these in from the build error? Happy to update the PR once the correct hashes are known.

## Checklist

- [x] Package version updated
- [ ] Hashes updated (need nix to compute)
- [x] Builds and tests pass upstream

---
GitHub: https://github.com/NixOS/nixpkgs/pull/493460
base-commit: f215cad4ab3778232ee6555a68f5539eedd441b2
