From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd-sima: migrate to by-name
Date: Thu, 04 Dec 2025 00:05:17 +0000
Message-ID: <467652.r3537379217@nixpkgs.nixlore.dev>
In-Reply-To: <467652@nixpkgs.nixlore.dev>
References: <467652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467652#pullrequestreview-3537379217
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR migrates the `mpd-sima` package from the traditional package location to the `pkgs/by-name` directory structure, following Nixpkgs' modern organization conventions. It also includes a Python migration script to help automate similar migrations for other `toPythonApplication` packages in the future.

- Moves mpd-sima to the by-name directory structure
- Updates package dependencies to use modern Python packaging conventions (`dependencies` instead of `propagatedBuildInputs`)
- Adds an update script using `nix-update-script`

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| `pkgs/top-level/all-packages.nix` | Removes the mpd-sima entry since by-name packages are auto-discovered |
| `pkgs/by-name/mp/mpd-sima/package.nix` | Migrates package structure to modern Python conventions with dependencies attribute and adds update script |
| `migrate.py` | Adds utility script for automating future toPythonApplication migrations to by-name structure |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
