From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torpy: migrate to pyproject
Date: Sun, 02 Aug 2026 09:32:11 +0000
Message-ID: <547779.r4837962851@nixpkgs.nixlore.dev>
In-Reply-To: <547779@nixpkgs.nixlore.dev>
References: <547779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547779#pullrequestreview-4837962851
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR modernizes the `python3Packages.torpy` Nix expression to use the `pyproject` (PEP 517) build path instead of the legacy `format = "setuptools"` configuration, aligning with the ongoing “move `format` to `pyproject`” effort referenced in #515974 / #253154.

**Changes:**
- Migrate from `format = "setuptools"` to `pyproject = true` and declare `build-system = [ setuptools ]`.
- Switch runtime dependency declaration from `propagatedBuildInputs` to `dependencies`.
- Update the source fetch to use `fetchFromGitHub.tag` and the `finalAttrs` style.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
