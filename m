From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sentry-sdk: fix tests on Python 3.13 darwin | refactor
Date: Tue, 09 Jun 2026 22:57:24 +0000
Message-ID: <530123.r4463098554@nixpkgs.nixlore.dev>
In-Reply-To: <530123@nixpkgs.nixlore.dev>
References: <530123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530123#pullrequestreview-4463098554
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

> [!NOTE]
> Copilot was unable to run its full agentic suite in this review.

Adjusts the Darwin-specific test skip condition for `sentry-sdk` in Nix to apply starting with Python 3.13.

**Changes:**
- Changes the `pythonAtLeast` guard for a Darwin-only test exclusion list from `3.14` to `3.13`.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
