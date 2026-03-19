From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: fix type hints in extract-docstrings
Date: Thu, 19 Mar 2026 12:17:39 +0000
Message-ID: <501294.r3974706748@nixpkgs.nixlore.dev>
In-Reply-To: <501294@nixpkgs.nixlore.dev>
References: <501294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501294#pullrequestreview-3974706748
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the NixOS test-driver docstring extraction helper to use modern Python type-hint syntax, aligning it with the project’s existing Python (3.10+) typing style and resolving type-hint inconsistencies.

**Changes:**
- Remove the unused `typing.List` import.
- Replace `List[...]` annotations with built-in generics `list[...]` in function signatures.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.

You can also share your feedback on Copilot code review. [Take the survey](https://www.surveymonkey.com/r/XP6L3XJ).
