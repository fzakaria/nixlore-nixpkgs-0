From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Vscode 1.110
Date: Wed, 04 Mar 2026 21:43:43 +0000
Message-ID: <496708.r3892214955@nixpkgs.nixlore.dev>
In-Reply-To: <496708@nixpkgs.nixlore.dev>
References: <496708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496708#pullrequestreview-3892214955
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the VS Code package to 1.110 and adjusts version handling so downloads work even when upstream releases are tagged as `X.Y` but binaries are served under `X.Y.Z`.

**Changes:**
- Bumped VS Code version/rev and updated hashes for all supported platforms.
- Added a `downloadVersion` normalization to pad `version` to `X.Y.Z` for download URLs.
- Relaxed the updater script’s version validation to allow `X.Y` tags.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 3 comments.

| File | Description |
| ---- | ----------- |
| pkgs/applications/editors/vscode/vscode.nix | Bumps VS Code to 1.110 and normalizes the download URL version format. |
| pkgs/applications/editors/vscode/update-vscode.sh | Accepts `X.Y` versions from GitHub tags in addition to `X.Y.Z`. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
