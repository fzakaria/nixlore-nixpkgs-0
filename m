From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: 5.2.1 -> 5.2.2, support darwin
Date: Sat, 13 Jun 2026 06:08:41 +0000
Message-ID: <531249.r4491001902@nixpkgs.nixlore.dev>
In-Reply-To: <531249@nixpkgs.nixlore.dev>
References: <531249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531249#pullrequestreview-4491001902
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

> [!NOTE]
> Copilot was unable to run its full agentic suite in this review.

Refactors the Charles Nix derivations to support per-system source selection (including macOS DMG builds) and bumps Charles 5 to 5.2.

**Changes:**
- Refactor `generic` to take a `sources` attrset keyed by `stdenv.hostPlatform.system` and compute `meta.platforms` from it.
- Add Darwin support via `undmg` and a conditional `installPhase`.
- Update `charles5` to version 5.2 and add per-system URLs/hashes for Charles 3/4/5.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
