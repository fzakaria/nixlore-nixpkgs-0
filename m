From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: 1.109.5 -> 1.111
Date: Mon, 09 Mar 2026 15:57:13 +0000
Message-ID: <498274.r3916435231@nixpkgs.nixlore.dev>
In-Reply-To: <498274@nixpkgs.nixlore.dev>
References: <498274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498274#pullrequestreview-3916435231
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the Nixpkgs `vscode` package to the upstream VS Code 1.111 release series and adjusts the fetch/update logic to better handle upstream version formatting differences.

**Changes:**
- Bump VS Code from `1.109.5` to `1.111.0`, updating platform hashes and the Remote SSH server `rev`/hash.
- Normalize the download URL version segment to `X.Y.Z` via `downloadVersion` for `update.code.visualstudio.com`.
- Relax the update script’s GitHub tag validation to accept both `X.Y` and `X.Y.Z` tag formats.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/applications/editors/vscode/vscode.nix | Version/rev/hash updates; introduce `downloadVersion` and use it in the download URL/name. |
| pkgs/applications/editors/vscode/update-vscode.sh | Accept `X.Y` tags in addition to `X.Y.Z` when determining latest upstream release. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
