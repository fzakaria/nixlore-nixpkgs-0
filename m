From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: hardcode meta.description to a string
Date: Wed, 29 Oct 2025 00:00:42 +0000
Message-ID: <456618.r3391270370@nixpkgs.nixlore.dev>
In-Reply-To: <456618@nixpkgs.nixlore.dev>
References: <456618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456618#pullrequestreview-3391270370
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR replaces dynamic references to `meta.description` with hardcoded description strings in desktop items and pkg-config files across multiple packages. The change eliminates runtime dependencies on meta attributes, making the desktop and pkg-config files more self-contained.

- Replaces `finalAttrs.meta.description` and `meta.description` references with literal description strings in desktop items
- Updates pkg-config Description fields for `blst` and `angle` packages with literal strings
- Removes unnecessary `rec` keyword from `bluemail` and `antimatter-dimensions` packages where no recursion is needed after these changes

### Reviewed Changes

Copilot reviewed 25 out of 25 changed files in this pull request and generated 1 comment.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/by-name/de/deltachat-desktop/package.nix | Replaces meta.description reference with hardcoded string in desktop item comment |
| pkgs/by-name/da/daggerfall-unity/package.nix | Replaces meta.description reference with hardcoded string in desktop item comment |
| pkgs/by-name/co/conduktor/package.nix | Replaces meta.description reference with hardcoded string in desktop item genericName |
| pkgs/by-name/cl/clonehero/package.nix | Replaces meta.description reference with hardcoded string in desktop item comment |
| pkgs/by-name/ce/celestegame/package.nix | Updates desktop item comment with hardcoded string |
| pkgs/by-name/ce/celeste64/package.nix | Replaces meta.description reference with hardcoded string in desktop item comment |
| pkgs/by-name/ca/caprine/package.nix | Replaces meta.description reference with hardcoded string in desktop item comment |
| pkgs/by-name/ca/camunda-modeler/package.nix | Replaces meta.description reference with hardcoded string in desktop item comment |
| pkgs/by-name/br/brmodelo/package.nix | Replaces meta.description reference with hardcoded string in desktop item comment |
| pkgs/by-name/bl/bluemail/package.nix | Replaces meta.description reference and removes unnecessary rec keyword |
| pkgs/by-name/bl/blst/package.nix | Replaces meta.description reference with hardcoded string in pkg-config Description field |
| pkgs/by-name/bl/blockbench/package.nix | Replaces meta.description reference with hardcoded string in desktop item comment |
| pkgs/by-name/bi/bite/package.nix | Replaces meta.description reference with hardcoded string in desktop item comment |
| pkgs/by-name/ba/ballerburg/package.nix | Replaces meta.description reference with hardcoded string in desktop item comment |
| pkgs/by-name/ar/armitage/package.nix | Replaces meta.description reference with hardcoded string in desktop item comment |
| pkgs/by-name/ar/ariang/package.nix | Replaces meta.description references with hardcoded strings in desktop item genericName and comment |
| pkgs/by-name/ar/archi/package.nix | Replaces meta.description reference with hardcoded string in desktop item comment |
| pkgs/by-name/ap/appflowy/package.nix | Replaces meta.description reference with hardcoded string in desktop item comment |
| pkgs/by-name/an/anytype/package.nix | Replaces meta.description reference with hardcoded string in desktop item comment |
| pkgs/by-name/an/anvil-editor/package.nix | Replaces meta.description reference with hardcoded string in desktop item comment |
| pkgs/by-name/an/antimatter-dimensions/package.nix | Replaces meta.description reference and removes unnecessary rec keyword |
| pkgs/by-name/an/angle/package.nix | Replaces meta.description reference with hardcoded string in pkg-config Description field |
| pkgs/by-name/al/alephone/package.nix | Replaces meta.description reference with hardcoded string in desktop item comment |
| pkgs/by-name/ab/abaddon/package.nix | Replaces meta.description reference with hardcoded string in desktop item genericName |
| pkgs/by-name/_2/_2ship2harkinian/package.nix | Replaces meta.description reference with hardcoded string in desktop item comment |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
