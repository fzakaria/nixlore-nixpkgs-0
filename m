From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qnotero: use PEP517 python packaging
Date: Wed, 05 Nov 2025 19:58:25 +0000
Message-ID: <458918.r3424070583@nixpkgs.nixlore.dev>
In-Reply-To: <458918@nixpkgs.nixlore.dev>
References: <458918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458918#pullrequestreview-3424070583
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR modernizes the qnotero package by migrating from the old setuptools format to the new pyproject-based build system.

- Updated build configuration from `format = "setuptools"` to `pyproject = true`
- Migrated package dependencies to new field names (`build-system` and `dependencies`)
- Modernized substitution commands to use `--replace-fail` instead of `--replace`

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
