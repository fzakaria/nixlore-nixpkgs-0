From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: hardcode pname, meta.description values
Date: Tue, 28 Oct 2025 00:24:29 +0000
Message-ID: <456336.r3386051009@nixpkgs.nixlore.dev>
In-Reply-To: <456336@nixpkgs.nixlore.dev>
References: <456336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456336#pullrequestreview-3386051009
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR refactors multiple package definitions to hardcode literal string values instead of using the `pname` variable and `meta.description` attribute. This improves code clarity by making package names and descriptions explicit at their point of use, reducing indirection and potential maintenance issues when these values need to be referenced.

Key changes:
- Replaced `pname` variable references with hardcoded package name strings
- Replaced `meta.description` references with hardcoded description strings
- Updated URL constructions and file paths to use literal package names

### Reviewed Changes

Copilot reviewed 13 out of 13 changed files in this pull request and generated no comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/by-name/go/go-jet/package.nix | Hardcoded owner field in fetchFromGitHub |
| pkgs/by-name/gn/gnubg/package.nix | Hardcoded desktop item fields and description |
| pkgs/by-name/gn/gnote/package.nix | Hardcoded package name in URL and update script |
| pkgs/by-name/ex/exactaudiocopy/package.nix | Hardcoded desktop item fields and package name |
| pkgs/by-name/em/emuflight-configurator/package.nix | Hardcoded package name in install paths and desktop item |
| pkgs/by-name/ea/eaglemode/package.nix | Hardcoded package name in URL and install paths |
| pkgs/by-name/dc/dconf/package.nix | Hardcoded package name in source URL |
| pkgs/by-name/cs/csv2odf/package.nix | Hardcoded package name in source URL |
| pkgs/by-name/cs/csmith/package.nix | Hardcoded package name in URL and install paths |
| pkgs/by-name/cl/classicube/package.nix | Hardcoded desktop item name fields |
| pkgs/by-name/ca/catppuccin-kvantum/package.nix | Hardcoded package name in error messages and attribute |
| pkgs/by-name/ca/cantarell-fonts/package.nix | Hardcoded package name in update script |
| pkgs/applications/audio/rakarrack/default.nix | Hardcoded package name in source URL |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
