From: "Juskashi" <Juskashi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] tokentopper: init at 0.6.1
Date: Sun, 19 Jul 2026 06:41:02 +0000
Message-ID: <543426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543426
X-GitHub-Login: Juskashi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TokenTopper is a Professional AI Usage Index for Claude Code, Codex, and OpenCode. This adds the 0.5.1 CLI as a top-level by-name package, an update script, a privacy-contract smoke test, and the upstream maintainer entry.

The package was evaluated and built in a Nix sandbox against current Nixpkgs master. Its installed CLI version, public JSON schema, absence of machine identity in public JSON, and passthru smoke test were verified in [the upstream-preparation workflow](https://github.com/Kalmantic/tokentopper/actions/runs/29676607119).

Automation disclosure: this commit and PR summary were prepared with OpenAI Codex (GPT-5). The package expression was checked with deterministic fixed-output hashes and the sandboxed workflow above. This draft must be reviewed by the submitting human before it is marked ready.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Package tests at `passthru.tests`.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files.
- [x] Fits the Nixpkgs contribution and package conventions.
- [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/543426
base-commit: 7267c55255cdc13cfda3174fc4cc3a84ec37b3f8
