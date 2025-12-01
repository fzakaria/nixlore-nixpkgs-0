From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugwarrior: migrate to by-name
Date: Mon, 01 Dec 2025 17:31:58 +0000
Message-ID: <466887.r3526198534@nixpkgs.nixlore.dev>
In-Reply-To: <466887@nixpkgs.nixlore.dev>
References: <466887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466887#pullrequestreview-3526198534
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR migrates the `bugwarrior` package to the modern `by-name` structure and updates it from version 1.8.0 to 2.0.0. The package is converted to use pyproject-based builds and includes updated dependencies to support the new version.

- Relocates package definition from `pkgs/development/python-modules/bugwarrior/` to `pkgs/by-name/bu/bugwarrior/`
- Updates package from version 1.8.0 to 2.0.0 with refreshed hash
- Modernizes build system to pyproject format and updates dependencies (adds `pydantic` and `tomli`, removes `future`)

### Reviewed changes

Copilot reviewed 3 out of 3 changed files in this pull request and generated 3 comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/python-packages.nix | Removes old package reference to prevent duplication |
| pkgs/development/python-modules/bugwarrior/default.nix | Deletes old package definition as part of migration |
| pkgs/by-name/bu/bugwarrior/package.nix | New modernized package definition with updated version and dependencies |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
