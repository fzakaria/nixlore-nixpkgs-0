From: "t4ce" <t4ce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] termdir: init at 0.14.0
Date: Wed, 26 Aug 2026 21:08:58 +0000
Message-ID: <556829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556829
X-GitHub-Login: t4ce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `termdir`, a fast terminal directory explorer operated with the short `td` command.

Upstream: https://github.com/t4ce/texplo
Release: https://github.com/t4ce/texplo/releases/tag/v0.14.0

## Things done

- Built on platform:
  - [x] x86_64-linux (Ubuntu)
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Upstream test suite (`cargo test --locked --all-targets`, 13 tests)
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of `td` from the Nix result.
- [x] Fits the relevant Nixpkgs contribution and package guidelines.
- [x] Follows the automation/AI policy.

## AI disclosure

OpenAI Codex was used interactively to audit upstream release readiness, draft the package expression and maintainer entry, and run checks. The upstream author reviewed and directed the work. The upstream Rust test suite passed locally, and the Nix package was built and launched successfully on Ubuntu x86_64-linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/556829
base-commit: 6c3238458c041c6a702ad1f4ee680d6829c4ae2d
