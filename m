From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helm-schema-gen: init at 0.20.2
Date: Sat, 07 Feb 2026 12:43:59 +0000
Message-ID: <487946.r3766993142@nixpkgs.nixlore.dev>
In-Reply-To: <487946@nixpkgs.nixlore.dev>
References: <487946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487946#pullrequestreview-3766993142
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR adds `helm-schema-gen` to nixpkgs, packaging the upstream Go-based tool (and Helm plugin assets) so it can be installed and used with a versioned, reproducible build.

**Changes:**
- Added a new `buildGoModule` package definition for `helm-schema-gen` at version `0.20.2`, including plugin.yaml installation and a `helm-schema-gen` wrapper symlink.
- Added a new maintainer entry (`ojsef39`) to `maintainers/maintainer-list.nix`.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 3 comments.

| File | Description |
| ---- | ----------- |
| `pkgs/by-name/he/helm-schema-gen/package.nix` | Introduces the `helm-schema-gen` package build/install logic, version check hook, and update script passthru. |
| `maintainers/maintainer-list.nix` | Adds maintainer metadata needed for `meta.maintainers`. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
