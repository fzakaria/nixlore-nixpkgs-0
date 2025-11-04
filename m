From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] image_optim: migrate to by-name
Date: Tue, 04 Nov 2025 14:39:47 +0000
Message-ID: <458489.r3416831789@nixpkgs.nixlore.dev>
In-Reply-To: <458489@nixpkgs.nixlore.dev>
References: <458489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458489#pullrequestreview-3416831789
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR migrates the `image_optim` package to the `by-name` directory structure and updates the lib attribute references to use qualified names.

- Moved `image_optim` from `applications/graphics/` to `by-name/im/image_optim/`
- Updated lib attribute references to use qualified names (e.g., `lib.licenses.mit`)
- Removed the callPackage entry from `all-packages.nix`

### Reviewed Changes

Copilot reviewed 2 out of 5 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed callPackage entry for image_optim |
| pkgs/by-name/im/image_optim/package.nix | Updated lib attributes to use qualified names |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
