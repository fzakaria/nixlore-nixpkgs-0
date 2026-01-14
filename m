From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnschef: migrate to by-name and update Python packaging
Date: Wed, 14 Jan 2026 21:30:19 +0000
Message-ID: <480168.r3662862557@nixpkgs.nixlore.dev>
In-Reply-To: <480168@nixpkgs.nixlore.dev>
References: <480168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480168#pullrequestreview-3662862557
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This pull request migrates the `dnschef` package to the modern `pkgs/by-name` directory structure and updates it to use current Python packaging conventions in Nixpkgs.

**Changes:**
- Relocated the package from `pkgs/tools/networking/dnschef/default.nix` to `pkgs/by-name/dn/dnschef/package.nix`
- Updated Python packaging to use `python3Packages.buildPythonApplication` with the `dependencies` attribute instead of the deprecated `propagatedBuildInputs`
- Modernized hash format from `sha256` to SRI format (`hash`)

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed legacy package reference as it now auto-loads from by-name |
| pkgs/by-name/dn/dnschef/package.nix | Refactored to use modern Python packaging conventions and updated to new location |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
