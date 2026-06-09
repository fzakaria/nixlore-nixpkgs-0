From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qcengine: 0.50.0rc2 -> 0.50.0
Date: Tue, 09 Jun 2026 12:27:25 +0000
Message-ID: <529911.r4458486672@nixpkgs.nixlore.dev>
In-Reply-To: <529911@nixpkgs.nixlore.dev>
References: <529911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529911#pullrequestreview-4458486672
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

> [!NOTE]
> Copilot was unable to run its full agentic suite in this review.

Updates the Nix packaging for `qcengine` to the final 0.50.0 release and adjusts the declared Python dependencies accordingly.

**Changes:**
- Bumped `qcengine` from `0.50.0rc2` to `0.50.0` (with updated source hash).
- Updated runtime dependency set (removed `msgpack`/`numpy`, added `packaging`, reordered deps).
- Removed `optional-dependencies` extras and simplified `nativeCheckInputs`.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
