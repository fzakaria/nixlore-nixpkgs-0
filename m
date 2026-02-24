From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetro-tui: init at 3.6.1
Date: Tue, 24 Feb 2026 11:00:33 +0000
Message-ID: <493620.r3846870081@nixpkgs.nixlore.dev>
In-Reply-To: <493620@nixpkgs.nixlore.dev>
References: <493620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493620#pullrequestreview-3846870081
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR introduces a new Nixpkgs package for the Rust terminal game `tetro-tui` and adds the contributor as a listed maintainer.

**Changes:**
- Added `pkgs/by-name/te/tetro-tui/package.nix` to build and install `tetro-tui` (including a `.desktop` entry).
- Added a new maintainer entry (`gl1tchxd`) to `maintainers/maintainer-list.nix`.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/te/tetro-tui/package.nix | New Rust derivation for `tetro-tui`, including update script hook and desktop item installation. |
| maintainers/maintainer-list.nix | Registers `gl1tchxd` so the package can list an in-tree maintainer. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
