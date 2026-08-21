From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kate-discord-rpc: init at 0-unstable-2026-03-17
Date: Fri, 21 Aug 2026 15:33:18 +0000
Message-ID: <555102.r4994914620@nixpkgs.nixlore.dev>
In-Reply-To: <555102@nixpkgs.nixlore.dev>
References: <555102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555102#pullrequestreview-4994914620
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR introduces a new Nixpkgs package, `kate-discord-rpc`, providing a Discord Rich Presence plugin for the KDE Kate text editor via a CMake-based build.

**Changes:**
- Added a new `stdenv.mkDerivation` for `kate-discord-rpc` (unstable snapshot) sourced from GitHub.
- Declared KDE/Qt and RapidJSON dependencies and enabled Qt wrapping for runtime integration.

---

💡 Add a `code-review` agent skill </NixOS/nixpkgs/new/master?filename=.github/skills/code-review/SKILL.md> or configure MCP servers for context-aware, tailored reviews. Learn more in the docs. <https://docs.github.com/en/copilot/how-tos/use-copilot-agents/request-a-code-review/use-code-review#mcp-servers-and-agent-skills>
