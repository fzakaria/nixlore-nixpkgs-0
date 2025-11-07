From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topydo: modernize Python packaging
Date: Fri, 07 Nov 2025 13:57:50 +0000
Message-ID: <459463.r3434104529@nixpkgs.nixlore.dev>
In-Reply-To: <459463@nixpkgs.nixlore.dev>
References: <459463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459463#pullrequestreview-3434104529
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR modernizes the topydo package's Python packaging setup to align with current Nixpkgs best practices for Python packages, including updating attribute names, build system configuration, and metadata formatting.

**Key changes:**
- Migrates to modern Python packaging attributes (`pyproject = true`, `dependencies`, `build-system`)
- Switches from `python3.pkgs` to `python3Packages` for consistency
- Improves `fetchFromGitHub` configuration using `tag`/`hash` instead of `rev`/`sha256`

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
