From: "vomba" <vomba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] code-cursor: 3.11.19 -> 3.12.17
Date: Sun, 19 Jul 2026 08:05:52 +0000
Message-ID: <543448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543448
X-GitHub-Login: vomba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Update code-cursor from 3.11.19 to 3.12.17

https://cursor.com/changelog

## Things done

- Built on platform:
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests
  - [ ] Package tests at `passthru.tests` (none defined: `tests = { }`)
- [x] Ran `nixpkgs-review` on this PR
- [x] Tested basic functionality of all binary files (verified app bundle version `3.12.17` and notarized signature via `spctl`)
- [x] Fits CONTRIBUTING.md, pkgs/README.md
- [x] Follows the automation/AI policy

## Test plan
- [x] `nix-build -A code-cursor` on aarch64-darwin
- [x] `nixpkgs-review pr 543448` — 1 package built (`code-cursor`)
- [x] `spctl -a -vv` reports accepted / Notarized Developer ID
- [x] `CFBundleShortVersionString` is `3.12.17`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/543448
base-commit: 2350bde469c4f37c24ab8cd598f751e653a5f21e
