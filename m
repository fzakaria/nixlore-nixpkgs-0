From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-town: fix darwin build
Date: Sat, 16 May 2026 14:03:05 +0000
Message-ID: <520929.r4303727992@nixpkgs.nixlore.dev>
In-Reply-To: <520929@nixpkgs.nixlore.dev>
References: <520929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520929#pullrequestreview-4303727992
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adjusts the list of skipped Go tests for the `git-town` package to fix the Darwin build by removing tests that now pass and skipping a new flaky test that fails due to a `.git/index.lock` timing issue.

**Changes:**
- Remove previously-skipped tests (`TestGodog`, `TestTestCommands/CreateChildFeatureBranch`, `TestTestCommands/CreateChildBranch`, `TestTestCommands/CreateLocalBranchUsingGitTown`) from the skip list.
- Add `TestFrontendRunner_RetryOnIndexLock` to the skip list with a comment explaining the timing issue.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
