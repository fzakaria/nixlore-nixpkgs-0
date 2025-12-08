From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.formatron: init at 0.5.0
Date: Mon, 08 Dec 2025 11:32:15 +0000
Message-ID: <468950.r3551557666@nixpkgs.nixlore.dev>
In-Reply-To: <468950@nixpkgs.nixlore.dev>
References: <468950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468950#pullrequestreview-3551557666
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR introduces the `formatron` Python package (v0.5.0) and its dependencies (`kbnf` and `general-sam`) in preparation for upstreaming exllamav2 and exllamav3 from an external repository. Formatron is a library for controlling the output format of language models with minimal overhead.

**Key changes:**
- Added three new Python packages with Rust/maturin-based builds
- Proper alphabetical ordering in python-packages.nix
- Metadata includes appropriate licenses and maintainer information

### Reviewed changes

Copilot reviewed 4 out of 5 changed files in this pull request and generated 1 comment.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/top-level/python-packages.nix | Added callPackage entries for formatron, general-sam, and kbnf in alphabetical order |
| pkgs/development/python-modules/kbnf/default.nix | New package definition for kbnf (v0.4.2) with Rust/maturin build system |
| pkgs/development/python-modules/kbnf/Cargo.lock | Cargo lock file for kbnf Rust dependencies |
| pkgs/development/python-modules/general-sam/default.nix | New package definition for general-sam (v1.0.3) with Rust/maturin build system |
| pkgs/development/python-modules/formatron/default.nix | Main package definition for formatron (v0.5.0) with optional vllm and transformers support |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
