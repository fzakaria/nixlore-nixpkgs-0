From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyiceberg: relax cachetools dependency
Date: Tue, 21 Jul 2026 14:01:37 +0000
Message-ID: <544231.r4745442926@nixpkgs.nixlore.dev>
In-Reply-To: <544231@nixpkgs.nixlore.dev>
References: <544231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544231#pullrequestreview-4745442926
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Relaxes `pyiceberg`’s Python dependency constraints in nixpkgs so the package can build with nixpkgs’ newer `cachetools` release, until upstream resolves the overly strict pin (noted as fixed from `pyiceberg` v0.12).

**Changes:**
- Add `cachetools` to `pythonRelaxDeps` for `pyiceberg` to ignore the upstream `<7.0` constraint against nixpkgs’ `cachetools` 7.1.4.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
