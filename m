From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: 9.0.6 -> 10.0.0
Date: Sat, 22 Aug 2026 15:39:45 +0000
Message-ID: <555429.r5000489302@nixpkgs.nixlore.dev>
In-Reply-To: <555429@nixpkgs.nixlore.dev>
References: <555429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555429#pullrequestreview-5000489302
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates Zotero to 10.0.0 and adapts its Nix build for renamed and updated components.

**Changes:**
- Updates Zotero sources and npm dependency hashes.
- Replaces `pdf-worker` with `document-worker` and adds Pango build support.
- Updates patches and disables failing tests.

### Reviewed changes

Copilot reviewed 4 out of 4 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| `package.nix` | Updates package version, component builds, dependencies, and test exclusions. |
| `js-build-fixes.patch` | Adapts offline build handling for document-worker. |
| `avoid-git.patch` | Removes Git revision lookup for document-worker. |
| `fix-x86_64-darwin.patch` | Removes a fix now included upstream. |

---

💡 Add a `code-review` agent skill </NixOS/nixpkgs/new/master?filename=.github/skills/code-review/SKILL.md> or configure MCP servers for context-aware, tailored reviews. Learn more in the docs. <https://docs.github.com/en/copilot/how-tos/use-copilot-agents/request-a-code-review/use-code-review#mcp-servers-and-agent-skills>
