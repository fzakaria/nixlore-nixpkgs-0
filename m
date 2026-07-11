From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shoko-webui: 2.4.1 -> 2.5.9; shoko: 5.3.1 -> 5.3.3
Date: Sat, 11 Jul 2026 22:02:36 +0000
Message-ID: <540872.r4678830150@nixpkgs.nixlore.dev>
In-Reply-To: <540872@nixpkgs.nixlore.dev>
References: <540872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540872#pullrequestreview-4678830150
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the Shoko ecosystem packages in nixpkgs to newer upstream stable releases, keeping the server and its WebUI in sync with upstream’s stated minimum server requirement.

**Changes:**
- Bumped `shoko` (ShokoServer) from `5.3.1` to `5.3.3` and updated the source hash accordingly.
- Bumped `shoko-webui` (Shoko-WebUI) from `2.4.1` to `2.5.9`, updating both the source hash and the `fetchPnpmDeps` hash.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/sh/shoko/package.nix | Updates ShokoServer version and fetch hash to 5.3.3. |
| pkgs/by-name/sh/shoko-webui/package.nix | Updates Shoko-WebUI version, source hash, and pnpm dependency hash to 2.5.9. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
