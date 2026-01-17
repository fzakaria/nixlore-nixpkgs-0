From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muscle: switch to finalAttrs and fix sourceRoot
Date: Sat, 17 Jan 2026 19:00:19 +0000
Message-ID: <481120.r3674332508@nixpkgs.nixlore.dev>
In-Reply-To: <481120@nixpkgs.nixlore.dev>
References: <481120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481120#pullrequestreview-3674332508
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR modernizes the `muscle` package definition by adopting the `finalAttrs` pattern and making corresponding updates for consistency and correctness.

**Changes:**
- Refactored from `rec` pattern to `finalAttrs` lambda pattern for better compatibility with modern Nixpkgs conventions
- Updated `fetchFromGitHub` to use `tag` parameter instead of `rev` and reference `finalAttrs.version`
- Corrected `sourceRoot` to use `finalAttrs.src.name` for consistency with the new pattern

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
