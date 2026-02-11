From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.109.0 -> 1.109.2
Date: Wed, 11 Feb 2026 19:21:06 +0000
Message-ID: <489506.r3786823781@nixpkgs.nixlore.dev>
In-Reply-To: <489506@nixpkgs.nixlore.dev>
References: <489506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489506#pullrequestreview-3786823781
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the packaged Visual Studio Code build in `pkgs/applications/editors/vscode/vscode.nix` to the latest upstream patch release, including refreshed platform source hashes and the corresponding `vscode-server` tarball hash used by the Remote SSH test setup.

**Changes:**
- Bumped VS Code version from `1.109.0` to `1.109.2`.
- Updated the upstream `rev` (commit) used for the Remote SSH server artifact.
- Refreshed SHA256 hashes for all supported platforms and the `vscode-server` fetch.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
