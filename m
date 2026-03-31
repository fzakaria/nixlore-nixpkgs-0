From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smux: init at 0.3.1
Date: Tue, 31 Mar 2026 13:18:45 +0000
Message-ID: <505348.r4037328347@nixpkgs.nixlore.dev>
In-Reply-To: <505348@nixpkgs.nixlore.dev>
References: <505348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505348#pullrequestreview-4037328347
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds a new Nixpkgs package for `smux` (a Rust-based tmux session manager) at upstream version `0.1.5`, including install-time generation of zsh completions and man pages, plus runtime PATH wrapping for required tools.

**Changes:**
- Introduce `pkgs/by-name/sm/smux/package.nix` using `buildRustPackage` and `fetchFromGitHub` at tag `v0.1.5`.
- Install generated zsh completions and man pages during the build.
- Add new maintainer entry `aietes` to `maintainers/maintainer-list.nix`.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/sm/smux/package.nix | New `smux` package definition, installs completions/manpages, wraps PATH for runtime deps. |
| maintainers/maintainer-list.nix | Adds `aietes` maintainer record used by the new package metadata. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
