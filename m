From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-25.11] Revert "zellij: 0.43.1 -> 0.44.1"
Date: Thu, 23 Apr 2026 02:39:32 +0000
Message-ID: <512626.r4159241473@nixpkgs.nixlore.dev>
In-Reply-To: <512626@nixpkgs.nixlore.dev>
References: <512626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512626#pullrequestreview-4159241473
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Reverts the `zellij` backport(s) on `release-25.11` to restore buildability with the branch’s Rust toolchain (`rustc 1.91.1`), addressing the reported Hydra build failure.

**Changes:**
- Downgrade `zellij` from `0.44.1` to `0.43.1` on `release-25.11`.
- Update the upstream source hash for the reverted tag.
- Update `cargoHash` to match the reverted version’s vendor set.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
