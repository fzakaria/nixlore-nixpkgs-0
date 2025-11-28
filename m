From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woeusb-ng: migrate to pyproject and modernize packaging
Date: Fri, 28 Nov 2025 00:58:33 +0000
Message-ID: <465788.r3517204923@nixpkgs.nixlore.dev>
In-Reply-To: <465788@nixpkgs.nixlore.dev>
References: <465788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465788#pullrequestreview-3517204923
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR modernizes the `woeusb-ng` package to use contemporary Nixpkgs Python packaging patterns by migrating to pyproject-based builds and improving dependency declarations.

### Key Changes
- Switched from `format = "setuptools"` to `pyproject = true` with explicit `build-system = [ python3Packages.setuptools ]`
- Removed `with python3Packages` pattern in favor of explicit `python3Packages.` qualification
- Updated GitHub source from `rev` to `tag` attribute and renamed `propagatedBuildInputs` to `dependencies`

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
