From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: refactor python 3 packages
Date: Sun, 11 Jan 2026 15:37:03 +0000
Message-ID: <479056.r3647920247@nixpkgs.nixlore.dev>
In-Reply-To: <479056@nixpkgs.nixlore.dev>
References: <479056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479056#pullrequestreview-3647920247
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR modernizes the packaging of three Python applications (`accelergy`, `adafruit-ampy`, and `xcat`) by adopting newer Nix packaging conventions and improving consistency across the codebase.

**Changes:**
- Refactored package definitions to use the `finalAttrs` pattern with `python3Packages.buildPythonApplication`
- Updated from deprecated `format = "pyproject"` to `pyproject = true`
- Modernized hash specifications and improved source fetching with `finalAttrs` references

### Reviewed changes

Copilot reviewed 3 out of 3 changed files in this pull request and generated 4 comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/xc/xcat/package.nix | Refactored to use `finalAttrs` pattern, updated hash format, changed `rev` to `tag`, and fixed maintainer/license fields |
| pkgs/by-name/ad/adafruit-ampy/package.nix | Switched to `finalAttrs` pattern and modernized hash specification |
| pkgs/by-name/ac/accelergy/package.nix | Updated to `pyproject = true` and fixed maintainer field syntax |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
