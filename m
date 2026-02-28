From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glances: 4.3.3 -> 4.5.0.5
Date: Sat, 28 Feb 2026 17:35:58 +0000
Message-ID: <489172.r3870627496@nixpkgs.nixlore.dev>
In-Reply-To: <489172@nixpkgs.nixlore.dev>
References: <489172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489172#pullrequestreview-3870627496
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the Nixpkgs `glances` Python application package to a newer upstream release, adjusting runtime dependencies and test configuration to keep the package building in the Nix sandbox.

**Changes:**
- Bumped `glances` from `4.3.3` to `4.5.0.5` (with updated source hash).
- Updated runtime dependencies (added `pyinstrument` and `python-jose`, removed `netifaces2`).
- Expanded pytest skips via `disabledTests` to ignore known failing upstream/sandbox-sensitive tests.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
