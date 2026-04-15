From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: 1.11.0 -> 1.15.0
Date: Wed, 15 Apr 2026 18:24:08 +0000
Message-ID: <510296.r4115926902@nixpkgs.nixlore.dev>
In-Reply-To: <510296@nixpkgs.nixlore.dev>
References: <510296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510296#pullrequestreview-4115926902
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the Nixpkgs `revive` Go linter package to a newer upstream release while simplifying the derivation and updating metadata/maintainership.

**Changes:**
- Bumped `revive` from `1.11.0` to `1.15.0` (including `src` hash and `vendorHash`).
- Removed git/date/commit metadata generation and related build/wrap logic; simplified `ldflags`.
- Updated `meta` (added longDescription/downloadPage, set maintainer, and restricted platforms).

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
