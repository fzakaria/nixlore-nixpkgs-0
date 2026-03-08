From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python31{2,3}Packages.localstack-ext: build error due to missing dependencies
Date: Sun, 08 Mar 2026 03:37:52 +0000
Message-ID: <497663.r3910789537@nixpkgs.nixlore.dev>
In-Reply-To: <497663@nixpkgs.nixlore.dev>
References: <497663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497663#pullrequestreview-3910789537
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Fixes `localstack-ext` build failures on newer Python versions by ensuring all required Python runtime dependencies are explicitly provided in the derivation, avoiding missing-import failures during build/install.

**Changes:**
- Add `click` to `localstack-ext` inputs and dependency list.
- Ensure `python-dateutil` is explicitly included (and consistently placed) in inputs/dependencies.
- Add `pyyaml` and `rich` to inputs and dependency list.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
