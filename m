From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p7zip: migrate to by-name
Date: Mon, 10 Nov 2025 17:34:57 +0000
Message-ID: <460404.r3444392703@nixpkgs.nixlore.dev>
In-Reply-To: <460404@nixpkgs.nixlore.dev>
References: <460404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460404#pullrequestreview-3444392703
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR migrates the p7zip package from the legacy package structure (`pkgs/tools/archivers/p7zip`) to the modern by-name structure (`pkgs/by-name/p7/p7zip`). The migration maintains the existing functionality while adhering to nixpkgs organization standards.

- Removes the old package definitions from `all-packages.nix`
- Creates new package files in the by-name directory structure
- Introduces a p7zip-rar variant as a separate by-name package

### Reviewed Changes

Copilot reviewed 2 out of 5 changed files in this pull request and generated no comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removes legacy p7zip package declarations |
| pkgs/by-name/p7/p7zip/package.nix | Main p7zip package definition with unfree option support |
| pkgs/by-name/p7/p7zip/setup-hook.sh | Setup hook for unpacking .7z archives |
| pkgs/by-name/p7/p7zip/update.sh | Update script for automating version updates |
| pkgs/by-name/p7/p7zip-rar/package.nix | Unfree variant with RAR support |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
