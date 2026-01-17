From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] romdirfs: switch to finalAttrs and modernize fetcher
Date: Sat, 17 Jan 2026 19:50:02 +0000
Message-ID: <481133.r3674395536@nixpkgs.nixlore.dev>
In-Reply-To: <481133@nixpkgs.nixlore.dev>
References: <481133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481133#pullrequestreview-3674395536
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This pull request modernizes the `romdirfs` package definition to align with current Nixpkgs best practices by adopting the `finalAttrs` pattern and updating source fetching conventions.

**Changes:**
- Refactored `mkDerivation` from using `rec` to the `finalAttrs` lambda pattern
- Updated `fetchFromGitHub` to use `tag` and `hash` parameters instead of `rev` and `sha256`

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
