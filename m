From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: migrate rev to tag
Date: Tue, 28 Oct 2025 19:05:28 +0000
Message-ID: <456534.r3390394095@nixpkgs.nixlore.dev>
In-Reply-To: <456534@nixpkgs.nixlore.dev>
References: <456534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456534#pullrequestreview-3390394095
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR migrates several package definitions from using `rev` to `tag` in their `fetchFromGitHub` calls. This change aligns with Nixpkgs best practices where version strings correspond to Git tags rather than raw commit references, making the package definitions more maintainable and semantically clearer.

**Key Changes:**
- Replaced `rev = version;` with `tag = version;` across multiple package definitions
- All changes maintain the same version values and hashes, indicating no functional change to the fetched sources

### Reviewed Changes

Copilot reviewed 7 out of 7 changed files in this pull request and generated no comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/applications/misc/ape/clex.nix | Changed from `rev` to `tag` for Clex package |
| pkgs/applications/editors/jupyter-kernels/clojupyter/default.nix | Changed from `rev` to `tag` for clojupyter package |
| pkgs/applications/editors/emacs/elisp-packages/manual-packages/tsc/package.nix | Changed from `rev` to `tag` for emacs-tree-sitter package |
| pkgs/applications/editors/emacs/elisp-packages/manual-packages/rect-mark/package.nix | Changed from `rev` to `tag` for rect-mark package |
| pkgs/applications/editors/emacs/elisp-packages/manual-packages/idris2-mode/package.nix | Changed from `rev` to `tag` for idris2-mode package |
| pkgs/applications/editors/cudatext/default.nix | Changed from `rev` to `tag` for CudaText package |
| pkgs/applications/display-managers/lightdm/default.nix | Changed from `rev` to `tag` for lightdm package |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
