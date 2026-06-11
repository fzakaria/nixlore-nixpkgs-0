From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mas: 6.0.1 -> 7.0.0
Date: Thu, 11 Jun 2026 04:16:06 +0000
Message-ID: <530592.r4473643188@nixpkgs.nixlore.dev>
In-Reply-To: <530592@nixpkgs.nixlore.dev>
References: <530592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530592#pullrequestreview-4473643188
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

> [!NOTE]
> Copilot was unable to run its full agentic suite in this review.

Updates the `mas` Nix package to the newest upstream release and adjusts the installed layout/patching so the wrapper script can find its runtime dependencies in the Nix store.

**Changes:**
- Bump `mas` from `6.0.1` to `7.0.0` (including updated platform hashes).
- Install the `libexec` `mas` binary in addition to the wrapper.
- Patch the wrapper to use Nix-provided `zsh` and `jq` paths.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
