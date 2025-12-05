From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] coqPackages.mkCoqDerivation: treewide modernization of mkCoqDerivation release hash format
Date: Fri, 05 Dec 2025 20:06:20 +0000
Message-ID: <444273.r3546262792@nixpkgs.nixlore.dev>
In-Reply-To: <444273@nixpkgs.nixlore.dev>
References: <444273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444273#pullrequestreview-3546262792
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR modernizes the hash format specification across Coq package derivations in nixpkgs, transitioning from the `sha256` attribute to the more generic `hash` attribute. The changes support multiple hash formats: SRI format (`sha256-...`), colon-separated format (`sha256:...`), and plain format (converted to colon-separated).

**Key Changes:**
- Systematically replaced `sha256 = ` with `hash = ` across 100+ Coq module files
- Preserved hash values in their existing formats (SRI, colon-separated, or converted plain to colon-separated)
- Applied changes consistently using a sed script as documented in the PR description

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
