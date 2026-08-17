From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gloomberb: init at 0.10.4
Date: Mon, 17 Aug 2026 19:55:53 +0000
Message-ID: <553698.r4954078958@nixpkgs.nixlore.dev>
In-Reply-To: <553698@nixpkgs.nixlore.dev>
References: <553698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553698#pullrequestreview-4954078958
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds a new Nix package for `gloomberb` (v0.10.4), packaging an upstream Bun/TypeScript TUI by vendoring a fixed-output `node_modules` set and producing a standalone executable via `bun build --compile`.

**Changes:**
- Introduces a fixed-output `node_modules` derivation using `bun install --frozen-lockfile --os="*" --cpu="*"` to share one hash across platforms.
- Builds a compiled `gloomberb` binary via `bun build --compile`, explicitly importing the platform-matching `@opentui/core-*` native package.
- Adds install check coverage via `versionCheckHook` (`gloomberb version`).

---

💡 Add a `code-review` agent skill </NixOS/nixpkgs/new/master?filename=.github/skills/code-review/SKILL.md> or configure MCP servers for context-aware, tailored reviews. Learn more in the docs. <https://docs.github.com/en/copilot/how-tos/use-copilot-agents/request-a-code-review/use-code-review#mcp-servers-and-agent-skills>
