From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dfmt: migrate to pyproject build
Date: Mon, 24 Nov 2025 00:21:45 +0000
Message-ID: <464418.r3498120385@nixpkgs.nixlore.dev>
In-Reply-To: <464418@nixpkgs.nixlore.dev>
References: <464418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464418#pullrequestreview-3498120385
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR successfully migrates the dfmt package from setuptools to pyproject build format using poetry-core as the build system.

**Key changes:**
- Migrates from `format = "setuptools"` to `format = "pyproject"` with poetry-core as the build backend
- Patches upstream pyproject.toml to replace deprecated `poetry.masonry.api` with `poetry.core.masonry.api` and updates poetry version requirement to poetry-core
- Modernizes the package structure by removing the `let` binding, changing from `python3` to `python3Packages`, and updating the hash format from sha256 to SRI

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
