From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acli: init at 1.3.7
Date: Wed, 03 Dec 2025 15:51:33 +0000
Message-ID: <446714.r3535737817@nixpkgs.nixlore.dev>
In-Reply-To: <446714@nixpkgs.nixlore.dev>
References: <446714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446714#pullrequestreview-3535737817
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR introduces the `acli` package (Atlassian Command Line Interface) at version 1.3.7-stable to nixpkgs. The package includes a custom update script that fetches version information from the Homebrew formula and an unwrapped derivation that installs the statically-linked binary with shell completions for multiple shells.

**Key Changes:**
- Adds a Python-based update script that parses the Homebrew formula to extract version and download URLs
- Implements platform-specific source handling for Linux and Darwin on both x86_64 and aarch64 architectures
- Creates an FHS environment wrapper for Linux to handle plugin dependencies

### Reviewed changes

Copilot reviewed 4 out of 4 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/ac/acli/update.py | Python script to fetch and parse version/source information from the Homebrew formula |
| pkgs/by-name/ac/acli/unwrapped.nix | Derivation for installing the unwrapped acli binary with shell completions |
| pkgs/by-name/ac/acli/sources.json | Version and download URLs for all supported platforms |
| pkgs/by-name/ac/acli/package.nix | Main package definition with FHS wrapper for Linux |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
