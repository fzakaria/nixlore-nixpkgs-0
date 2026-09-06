From: "rudenkornk" <rudenkornk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencode: 1.18.28 -> 1.18.29
Date: Sun, 06 Sep 2026 16:26:39 +0000
Message-ID: <560598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560598
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

Update OpenCode from 1.18.28 to the latest released version, [v1.18.29](https://github.com/anomalyco/opencode/releases/tag/v1.18.29).

This release includes the OpenAI/Codex provider fix for `openai/gpt-6-astra`.

Upstream fixes: https://github.com/anomalyco/opencode/pull/47384 and https://github.com/anomalyco/opencode/pull/47385


## Things Done

- [x] Built `opencode` and `opencode-desktop` on `x86_64-linux`.
- [x] Passed the CLI's `--version` installation check and generated shell completions.
- [x] Ran upstream `test/plugin/codex.test.ts` in an isolated Nix derivation: 45 passed, 0 failed, including the GPT-6 Astra regression cases.
- [x] Ran the package's treefmt checks and `git diff --check`.
- [x] Ran `nixpkgs-review` on this PR: [3 builds passed](https://github.com/NixOS/nixpkgs/pull/560598#issuecomment-5560611057).

Interactive desktop sessions and authenticated API calls were not tested.

## Automation

OpenCode (`openai/gpt-6-astra`) assisted with the package update, validation, and this PR description.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/560598
base-commit: 9ca02c965d7be1ab84ca371dfccf5725efebdeed
