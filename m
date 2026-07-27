From: "vomba" <vomba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] code-cursor: 3.12.30 -> 3.13.10
Date: Mon, 27 Jul 2026 09:59:23 +0000
Message-ID: <546232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546232
X-GitHub-Login: vomba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Update code-cursor from 3.12.30 to 3.13.10

https://cursor.com/changelog

## Things done

- Built on platform:
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests
  - [ ] Package tests at `passthru.tests` (none defined: `tests = { }`)
- [x] Ran `nixpkgs-review` on this PR
- [x] Tested basic functionality of all binary files (verified app bundle version `3.13.10` and notarized signature via `spctl`)
- [x] Fits CONTRIBUTING.md, pkgs/README.md
- [x] Follows the automation/AI policy

## Test plan
- [x] `nix-build -A code-cursor` on aarch64-darwin
- [x] `./result/bin/cursor --version` reports `3.13.10`
- [x] `spctl --assess --type execute -v` reports accepted / Notarized Developer ID
- [x] `nixpkgs-review pr 546232` — 1 package built (`code-cursor`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/546232
base-commit: acc5fb904035c2c354774d9580ce8ef03308c548
