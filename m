From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-town: fix darwin build
Date: Sat, 16 May 2026 12:45:54 +0000
Message-ID: <520895.r4303651662@nixpkgs.nixlore.dev>
In-Reply-To: <520895@nixpkgs.nixlore.dev>
References: <520895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520895#pullrequestreview-4303651662
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates the Nix packaging for `git-town` to address failing tests during the check phase (intended to restore successful builds on Darwin).

**Changes:**
- Adjusts the set of skipped Go tests by removing some entries from the skip regex and adding `TestFrontendRunner_RetryOnIndexLock` to the skipped list.
- Leaves previously skipped tests in place as commented-out list entries (effectively re-enabling them).

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
