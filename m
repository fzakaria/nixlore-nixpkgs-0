From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] harbor: init at 0.20.0
Date: Sun, 26 Jul 2026 09:35:19 +0000
Message-ID: <545885.r4781379617@nixpkgs.nixlore.dev>
In-Reply-To: <545885@nixpkgs.nixlore.dev>
References: <545885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545885#pullrequestreview-4781379617
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds initial Nixpkgs packaging for the Harbor framework ecosystem (core CLI/library, RewardKit, and optional plugins), including a new `dirhash` dependency and maintainer entry.

**Changes:**
- Introduces `python3Packages.harbor` plus top-level `harbor` application with feature toggles via `override`.
- Adds `harbor-rewardkit` (Python package + CLI app) and optional plugin packages `harbor-langsmith` and `harbor-atif2otel`.
- Adds `python3Packages.dirhash` and registers new maintainer `hobr`.

### Reviewed changes

Copilot reviewed 9 out of 9 changed files in this pull request and generated 2 comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/top-level/python-packages.nix | Registers new Harbor-related Python packages and `dirhash` in the Python package set. |
| pkgs/development/python-modules/harbor/default.nix | Adds core Harbor Python package build, including bundled web viewer build/test setup and feature flags. |
| pkgs/development/python-modules/harbor-rewardkit/default.nix | Adds RewardKit Python package build with optional extras and pytest checks. |
| pkgs/development/python-modules/harbor-langsmith/default.nix | Adds Harbor LangSmith plugin Python package definition. |
| pkgs/development/python-modules/harbor-atif2otel/default.nix | Adds ATIF→OpenTelemetry converter plugin Python package definition. |
| pkgs/development/python-modules/dirhash/default.nix | Adds `dirhash` Python package + CLI packaging and adjusts tests for Nix layout. |
| pkgs/by-name/ha/harbor/package.nix | Exposes `harbor` as a top-level application with configurable optional integrations. |
| pkgs/by-name/ha/harbor-rewardkit/package.nix | Exposes `harbor-rewardkit` as a top-level application. |
| maintainers/maintainer-list.nix | Adds new maintainer entry `hobr`. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
