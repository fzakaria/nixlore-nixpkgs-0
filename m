From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hovercraft: migrate to pyproject and modernize build inputs
Date: Fri, 28 Nov 2025 00:26:39 +0000
Message-ID: <465781.r3517164776@nixpkgs.nixlore.dev>
In-Reply-To: <465781@nixpkgs.nixlore.dev>
References: <465781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465781#pullrequestreview-3517164776
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR modernizes the hovercraft package by migrating from the legacy `format = "setuptools"` to the more recent `pyproject = true` build approach. The changes align with current Nixpkgs Python packaging standards without modifying the package version or source.

- Replaces `format = "setuptools"` with `pyproject = true` and explicit `build-system` declaration
- Normalizes `nativeCheckInputs` by removing the `with` pattern for clearer dependencies
- Standardizes `maintainers` to use a list format

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
