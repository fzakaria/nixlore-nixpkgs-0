From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hayabusa-sec: 3.7.0-unstable-2025-12-02 -> 4.0.0
Date: Thu, 06 Aug 2026 14:15:06 +0000
Message-ID: <549889.r4875565404@nixpkgs.nixlore.dev>
In-Reply-To: <549889@nixpkgs.nixlore.dev>
References: <549889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549889#pullrequestreview-4875565404
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the `hayabusa-sec` package in nixpkgs to the upstream 4.0.0 release, aligning the source fetch with tagged releases and improving package metadata/updating support.

**Changes:**
- Bump `hayabusa-sec` from `3.7.0-unstable-2025-12-02` to `4.0.0` and switch the GitHub source to `tag = "v${version}"` with updated hashes.
- Switch the update script from `unstableGitUpdater` to `gitUpdater` (tag-based, `rev-prefix = "v"`).
- Add `meta.changelog` and include an additional maintainer.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
