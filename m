From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bash: migrate to by-name
Date: Thu, 04 Dec 2025 00:21:01 +0000
Message-ID: <467654.r3537402589@nixpkgs.nixlore.dev>
In-Reply-To: <467654@nixpkgs.nixlore.dev>
References: <467654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467654#pullrequestreview-3537402589
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR migrates the bash package and its variants from the traditional package structure (`pkgs/shells/bash/5.nix`) to the new by-name structure (`pkgs/by-name/ba/bash/`). The migration extracts bash variants into separate packages while maintaining backwards compatibility.

- Moves bash package to by-name structure
- Separates bash variants (bashNonInteractive, bashFHS, bashInteractive, bashInteractiveFHS) into individual packages
- Includes all supporting files (patches, update scripts, patch definitions)

### Reviewed changes

Copilot reviewed 5 out of 13 changed files in this pull request and generated 4 comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removes bash package definitions that are now in by-name |
| pkgs/by-name/ba/bash/package.nix | Main bash package moved to by-name with all existing functionality |
| pkgs/by-name/ba/bashNonInteractive/package.nix | Non-interactive bash variant as separate package |
| pkgs/by-name/ba/bashInteractive/package.nix | Interactive bash variant (alias) as separate package |
| pkgs/by-name/ba/bashFHS/package.nix | FHS-compatible bash variant as separate package |
| pkgs/by-name/ba/bashInteractiveFHS/package.nix | Interactive FHS bash variant (alias) as separate package |
| pkgs/by-name/ba/bash/update-patch-set.sh | Script for updating bash patches moved to by-name |
| pkgs/by-name/ba/bash/pgrp-pipe-5.patch | Patch file moved to by-name |
| pkgs/by-name/ba/bash/fail-tests.patch | Test infrastructure patch moved to by-name |
| pkgs/by-name/ba/bash/failed-tests-output.patch | Test output patch moved to by-name |
| pkgs/by-name/ba/bash/fix-builtins-tests.patch | Builtins test fix moved to by-name |
| pkgs/by-name/ba/bash/fix-invocation-tests.patch | Invocation test fix moved to by-name |
| pkgs/by-name/ba/bash/bash-5.3-patches.nix | Patch list moved to by-name |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
