From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: maintenance updates for multiple packages
Date: Sat, 22 Nov 2025 16:15:31 +0000
Message-ID: <464036.r3496823886@nixpkgs.nixlore.dev>
In-Reply-To: <464036@nixpkgs.nixlore.dev>
References: <464036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464036#pullrequestreview-3496823886
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR performs maintenance updates across 35 packages to improve consistency and follow Nix packaging best practices. The changes standardize attribute naming conventions and modernize package definitions without altering functionality.

**Key Changes:**
- Standardize fetcher attributes by switching from `rev` to `tag` and `sha256` to `hash`
- Modernize package definitions using the `finalAttrs` pattern for better self-referencing
- Improve substitution safety by using `--replace-fail` variants
- Standardize Python packaging with `python3Packages` and `dependencies` attributes
- Fix .pc file circular dependencies by removing meta attribute interpolation

### Reviewed changes

Copilot reviewed 35 out of 35 changed files in this pull request and generated 1 comment.

Show a summary per file
| File | Description |
| ---- | ----------- |
| yyjson/package.nix | Updated to use `tag` attribute and fixed changelog URL to use version instead of src.rev |
| xml-tooling-c/package.nix | Converted to finalAttrs pattern and switched from `rev` to `tag` |
| viu/package.nix | Updated fetch attributes and removed `with lib` in meta block |
| ustr/package.nix | Switched from `rev` to `tag` attribute |
| unipicker/package.nix | Switched from `rev` to `tag` attribute |
| tuifimanager/package.nix | Standardized to python3Packages and switched to `dependencies` attribute |
| toolong/package.nix | Removed `with lib` from meta block |
| sxcs/package.nix | Simplified tag reference by removing `refs/tags/` prefix |
| raygui/package.nix | Fixed .pc file to avoid circular meta attribute interpolation |
| rasm/package.nix | Converted to finalAttrs pattern and updated tag attribute |
| ragnarwm/package.nix | Switched to `tag` attribute and updated to use `--replace-fail` |
| ps_mem/package.nix | Switched from `rev` to `tag` attribute |
| physac/package.nix | Fixed .pc file to avoid circular meta attribute interpolation |
| nph/package.nix | Switched from `rev` to `tag` attribute |
| mini-calc/package.nix | Switched from `rev` to `tag` attribute |
| libsv/package.nix | Converted to finalAttrs, updated hash attribute, and removed `with lib` |
| libowlevelzs/package.nix | Converted to finalAttrs, updated to `tag` and `hash` attributes |
| liboqs/package.nix | Switched to `tag` attribute and removed `with lib` from meta |
| ksh/package.nix | Updated `sha256` to `hash` for both source and patch |
| hueadm/package.nix | Switched from `rev` to `tag` attribute |
| hexedit/package.nix | Switched from `rev` to `tag` attribute |
| git-standup/package.nix | Updated tag attribute and fixed changelog URL |
| git-pr/package.nix | Switched from `rev` to `tag` attribute |
| gfold/package.nix | Switched from `rev` to `tag` attribute |
| gbsplay/package.nix | Switched from `rev` to `tag` attribute |
| fzf-make/package.nix | Updated tag attribute and fixed changelog URL |
| filterpath/package.nix | Switched from `rev` to `tag` attribute |
| diagrams-as-code/package.nix | Fixed test name to use hardcoded string instead of pname interpolation |
| criterion/package.nix | Converted to finalAttrs and updated tag references |
| cppi/package.nix | Converted to finalAttrs, updated hash attribute, and improved URL interpolation |
| coost/package.nix | Updated to `tag` attribute, switched to `--replace-fail`, and removed `with lib` |
| cista/package.nix | Converted to finalAttrs, updated to `tag` and `hash`, removed `with lib` |
| cano/package.nix | Switched from `rev` to `tag` attribute |
| banana-vera/package.nix | Updated `sha256` to `hash` attribute |
| autotrash/package.nix | Fixed changelog URL to use version variable instead of src.tag |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
