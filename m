From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-swap: init at 0.22.0
Date: Mon, 20 Jul 2026 12:44:25 +0000
Message-ID: <543837.r4735003039@nixpkgs.nixlore.dev>
In-Reply-To: <543837@nixpkgs.nixlore.dev>
References: <543837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543837#pullrequestreview-4735003039
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR introduces a new Nixpkgs package for `claude-swap`, a Python CLI application that helps switch between multiple Claude Code accounts and manage sessions/usage.

**Changes:**
- Added a new Python application derivation for `claude-swap` pinned to upstream `v0.22.0`.
- Declared runtime dependencies (`keyring`, `textual`, `truststore`) and enabled pytest-based checks.
- Wired up an `updateScript` and basic package metadata (homepage/changelog/mainProgram/maintainer).

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
