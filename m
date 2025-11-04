From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemstash: migrate to by name & refactor
Date: Tue, 04 Nov 2025 14:57:34 +0000
Message-ID: <458497.r3416916688@nixpkgs.nixlore.dev>
In-Reply-To: <458497@nixpkgs.nixlore.dev>
References: <458497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458497#pullrequestreview-3416916688
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR migrates the `gemstash` package from the legacy `pkgs/development/tools/` directory structure to the modern `pkgs/by-name/` directory structure, following Nixpkgs' organizational conventions. Additionally, it refactors the package definition to improve code style.

- Moves gemstash from `pkgs/development/tools/gemstash/` to `pkgs/by-name/ge/gemstash/`
- Removes the old package reference from `all-packages.nix`
- Updates package.nix to follow modern Nix best practices

### Reviewed Changes

Copilot reviewed 2 out of 5 changed files in this pull request and generated no comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removes the legacy callPackage reference for gemstash |
| pkgs/by-name/ge/gemstash/package.nix | Refactors package definition with improved style (removes `rec`, uses explicit strings, qualifies lib references) |
| pkgs/by-name/ge/gemstash/gemset.nix | Adds complete gem dependency specification for bundler |
| pkgs/by-name/ge/gemstash/Gemfile.lock | Adds bundler lockfile with pinned gem versions |
| pkgs/by-name/ge/gemstash/Gemfile | Adds minimal Gemfile for bundler |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
