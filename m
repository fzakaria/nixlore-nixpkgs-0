From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.continue.continue: version bump, add maintainer
Date: Fri, 15 Aug 2025 20:27:20 +0000
Message-ID: <433690.r3125057308@nixpkgs.nixlore.dev>
In-Reply-To: <433690@nixpkgs.nixlore.dev>
References: <433690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433690#pullrequestreview-3125057308
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR updates the VSCode Continue extension from version 1.1.49 to 1.1.76 and adds a new maintainer. The changes involve extracting the inline extension definition into a separate Nix file for better organization and maintainability.

- Version bump from 1.1.49 to 1.1.76 with updated platform-specific hashes
- Addition of new maintainer `flacks` alongside existing maintainer `raroh73`
- Refactoring from inline definition to dedicated package file structure

### Reviewed Changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/applications/editors/vscode/extensions/default.nix | Replaced inline extension definition with callPackage reference |
| pkgs/applications/editors/vscode/extensions/continue.continue/default.nix | New dedicated package file with updated version, hashes, and maintainer list |

---

**Tip:** Customize your code reviews with copilot-instructions.md. Create the file </NixOS/nixpkgs/new/master/.github?filename=copilot-instructions.md> or learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
