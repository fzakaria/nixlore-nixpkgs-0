From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lolcat: move package to by-name, update bundler, tidy metadata
Date: Tue, 25 Nov 2025 19:29:23 +0000
Message-ID: <465032.r3506520378@nixpkgs.nixlore.dev>
In-Reply-To: <465032@nixpkgs.nixlore.dev>
References: <465032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465032#pullrequestreview-3506520378
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR modernizes the lolcat package by migrating it to the by-name convention and updating its dependencies and metadata formatting.

- Migrates lolcat package files to `pkgs/by-name/lo/lolcat/` following the by-name convention
- Updates Bundler lockfile from version 2.5.22 to 2.7.2
- Refactors metadata to use explicit `lib.*` prefixes instead of `with lib;` pattern

### Reviewed changes

Copilot reviewed 2 out of 5 changed files in this pull request and generated no comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removes the old top-level entry for lolcat, now provided automatically via by-name |
| pkgs/by-name/lo/lolcat/package.nix | Refactors meta attribute to use explicit lib.* prefixes for licenses and maintainers |
| pkgs/by-name/lo/lolcat/gemset.nix | Adds gemset file with lolcat and its dependencies (manpages, optimist, paint) |
| pkgs/by-name/lo/lolcat/Gemfile.lock | Updates BUNDLED WITH version from 2.5.22 to 2.7.2 |
| pkgs/by-name/lo/lolcat/Gemfile | Adds Gemfile specifying the lolcat gem from rubygems.org |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
