From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programmer-calculator: switch to finalAttrs and modernize hash
Date: Sat, 17 Jan 2026 19:40:50 +0000
Message-ID: <481132.r3674375862@nixpkgs.nixlore.dev>
In-Reply-To: <481132@nixpkgs.nixlore.dev>
References: <481132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481132#pullrequestreview-3674375862
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR modernizes the `programmer-calculator` package definition by adopting current Nix packaging conventions. The changes refactor the derivation from the older `rec` pattern to the modern `finalAttrs` pattern, ensuring proper attribute finalization and improved maintainability.

**Changes:**
- Converted `mkDerivation rec` to `mkDerivation (finalAttrs: { ... })` pattern
- Updated `changelog` to reference `finalAttrs.version` for correct version interpolation
- Renamed `sha256` to `hash` in `fetchFromGitHub` following current Nix conventions

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
