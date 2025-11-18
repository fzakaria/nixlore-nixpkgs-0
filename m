From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: add versions to unstable tag, add unstable updater
Date: Tue, 18 Nov 2025 20:31:42 +0000
Message-ID: <462998.r3479694347@nixpkgs.nixlore.dev>
In-Reply-To: <462998@nixpkgs.nixlore.dev>
References: <462998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462998#pullrequestreview-3479694347
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR updates version strings for several packages to comply with nixpkgs versioning guidelines by ensuring all versions start with a digit. The changes add proper version prefixes to packages that were using the old "unstable-YYYY-MM-DD" format, converting them to the required "X.Y.Z-unstable-YYYY-MM-DD" or "0-unstable-YYYY-MM-DD" format.

- Adds version prefixes to unstable package versions per nixpkgs guidelines
- Updates source revisions and hashes for packages with actual upstream updates
- Ensures all version strings start with a digit as required for `nix-env` compatibility

### Reviewed Changes

Copilot reviewed 7 out of 7 changed files in this pull request and generated no comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/by-name/ww/wwcd/package.nix | Adds "0-" prefix to unstable version string |
| pkgs/by-name/wa/waylogout/package.nix | Updates to version 0.3 with new commit and hash |
| pkgs/by-name/rk/rkdeveloptool/package.nix | Adds "0-" prefix to unstable version string |
| pkgs/by-name/rk/rkdeveloptool-pine64/package.nix | Adds "1.1.8-" prefix to unstable version string |
| pkgs/by-name/jo/joomscan/package.nix | Updates to version 0.0.7 with new commit and hash |
| pkgs/by-name/go/google-fonts/package.nix | Updates to version 0.4.9 with new commit and hash |
| pkgs/by-name/bf/bfscripts/package.nix | Updates to version 3.9.7-1 with new commit and hash |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
