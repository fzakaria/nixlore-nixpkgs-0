From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: 1.107.1 -> 1.108.0
Date: Sun, 11 Jan 2026 07:09:27 +0000
Message-ID: <478946.r3647468431@nixpkgs.nixlore.dev>
In-Reply-To: <478946@nixpkgs.nixlore.dev>
References: <478946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478946#pullrequestreview-3647468431
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates VS Code from version 1.107.1 to 1.108.0, including all platform-specific hashes and an improvement to the update script.

**Changes:**
- Updated VS Code version from 1.107.1 to 1.108.0
- Updated git revision and all platform-specific hashes (x86_64-linux, x86_64-darwin, aarch64-linux, aarch64-darwin, armv7l-linux)
- Improved update script to fetch latest version more reliably by filtering all releases instead of relying on GitHub's "latest" endpoint

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/applications/editors/vscode/vscode.nix | Updated version number, git revision, and SHA256 hashes for all supported platforms and vscode-server |
| pkgs/applications/editors/vscode/update-vscode.sh | Improved version detection logic to fetch and filter all releases, ensuring the actual latest non-prerelease version is found |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
