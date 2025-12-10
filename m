From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.106.3 -> 1.107.0
Date: Wed, 10 Dec 2025 19:42:57 +0000
Message-ID: <469686.r3564218012@nixpkgs.nixlore.dev>
In-Reply-To: <469686@nixpkgs.nixlore.dev>
References: <469686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469686#pullrequestreview-3564218012
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates VS Code from version 1.106.3 to 1.107.0, updating all platform-specific hashes and adding new runtime dependencies required by the updated version.

- Version bump from 1.106.3 to 1.107.0
- Updated commit revision hash for VS Code Remote SSH functionality
- Added new dependencies: curl, openssl, webkitgtk_4_1, and libsoup_3 to buildInputs

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/applications/editors/vscode/vscode.nix | Updates version string to 1.107.0, revision hash, and all platform-specific source hashes for x86_64-linux, x86_64-darwin, aarch64-linux, aarch64-darwin, and armv7l-linux. Also updates the vscode-server hash for Remote SSH support. |
| pkgs/applications/editors/vscode/generic.nix | Adds four new dependencies (curl, webkitgtk_4_1, libsoup_3, and openssl) to function parameters and buildInputs for non-Darwin platforms to support new VS Code requirements. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
