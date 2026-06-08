From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 12:02:28 +0000
Message-ID: <525997.r4449260265@nixpkgs.nixlore.dev>
In-Reply-To: <525997@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#pullrequestreview-4449260265
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

> [!NOTE]
> Copilot was unable to run its full agentic suite in this review.

Adds Nix packaging for ThalesGroup’s *prototools* suite by introducing new Python modules (including Rust/PyO3 extensions) and exposing them via the top-level Python package set.

**Changes:**
- Added new Python packages: `fdp-scan`, `protoscan`, and `prototext-codec`.
- Added a `prototools` meta-package that bundles the Rust `prototext` CLI with the Python `protoscan` CLI.
- Wired these packages into `pkgs/top-level/python-packages.nix` for easy consumption.

### Reviewed changes

Copilot reviewed 5 out of 5 changed files in this pull request and generated 5 comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/top-level/python-packages.nix | Registers the new Python packages in the top-level Python package set. |
| pkgs/development/python-modules/prototext-codec/default.nix | Adds a Rust/PyO3-based Python extension package build. |
| pkgs/development/python-modules/protoscan/default.nix | Adds a Python CLI package build with shell completions/manpage generation. |
| pkgs/development/python-modules/fdp-scan/default.nix | Adds a Rust/PyO3-based Python extension package build. |
| pkgs/by-name/pr/prototools/package.nix | Adds a combined `prototools` package (Rust CLI + Python CLI). |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
