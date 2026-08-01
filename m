From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/image/repart: fix python formatting
Date: Sat, 01 Aug 2026 23:44:06 +0000
Message-ID: <548259.r4836103048@nixpkgs.nixlore.dev>
In-Reply-To: <548259@nixpkgs.nixlore.dev>
References: <548259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548259#pullrequestreview-4836103048
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Fixes a ruff/isort import-order lint failure in `amend-repart-definitions.py` introduced by the ruff 0.16.0 update, restoring successful evaluation/build of `config.system.build.image` and the `nixosTests.appliance-repart-image` test.

**Changes:**
- Reorders standard-library imports to satisfy ruff’s import-sorting rules.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
