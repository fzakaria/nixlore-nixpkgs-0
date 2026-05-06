From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.4.130 -> 6.4.131
Date: Wed, 06 May 2026 05:17:21 +0000
Message-ID: <517139.r4233359697@nixpkgs.nixlore.dev>
In-Reply-To: <517139@nixpkgs.nixlore.dev>
References: <517139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517139#pullrequestreview-4233359697
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

> [!NOTE]
> Copilot was unable to run its full agentic suite in this review.

Updates the Nixpkgs `metasploit-framework` package from 6.4.130 to 6.4.131, aligning the pinned Git/Gem sources and gem dependencies for the new upstream release.

**Changes:**
- Bump `metasploit-framework` to 6.4.131 and update the fetched source hash.
- Update `Gemfile` to point to the 6.4.131 tag.
- Refresh `gemset.nix` dependency versions/hashes, including adding new gems (`json-schema`, `mcp`).

### Reviewed changes

Copilot reviewed 3 out of 4 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/tools/security/metasploit/default.nix | Bumps package version and updates `fetchFromGitHub` hash for 6.4.131. |
| pkgs/tools/security/metasploit/Gemfile | Updates pinned git ref to the 6.4.131 tag. |
| pkgs/tools/security/metasploit/gemset.nix | Refreshes gem dependency set and hashes to match the updated bundle. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
