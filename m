From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: 1.11.0 -> 1.15.0
Date: Thu, 16 Apr 2026 11:26:46 +0000
Message-ID: <510296.r4120488702@nixpkgs.nixlore.dev>
In-Reply-To: <510296@nixpkgs.nixlore.dev>
References: <510296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510296#pullrequestreview-4120488702
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the Nixpkgs package for the Go linter **revive** to a newer upstream release and simplifies the derivation by removing git/date-derived build metadata, while updating package metadata/maintainers.

**Changes:**
- Bump `revive` from `1.11.0` to `1.15.0` (with updated `vendorHash`).
- Simplify source handling by removing `.git`-dependent `postFetch` and build-time commit/date injection.
- Update `meta` (add maintainer, expand descriptions, add download page, set platforms).

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
