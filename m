From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake-format: migrate to by-name
Date: Wed, 03 Dec 2025 23:20:32 +0000
Message-ID: <467640.r3537299915@nixpkgs.nixlore.dev>
In-Reply-To: <467640@nixpkgs.nixlore.dev>
References: <467640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467640#pullrequestreview-3537299915
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR migrates the `cmake-format` package to the `by-name` directory structure, following Nixpkgs' organizational conventions. The migration involves moving the package definition from `pkgs/development/tools/cmake-format` to `pkgs/by-name/cm/cmake-format/package.nix` and removing the explicit call from `all-packages.nix`.

**Key changes:**
- Removed the explicit package definition from `all-packages.nix`
- Created a new package file in the `by-name` directory structure
- Updated package definition to use modern Nixpkgs conventions (e.g., `dependencies` instead of `propagatedBuildInputs`, scoped `lib` references)

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 2 comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed explicit cmake-format package definition to enable automatic discovery from by-name |
| pkgs/by-name/cm/cmake-format/package.nix | New package definition using modern conventions and by-name structure |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
