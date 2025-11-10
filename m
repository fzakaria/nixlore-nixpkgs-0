From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamback: move to pkgs/by-name and modernize packaging
Date: Mon, 10 Nov 2025 22:14:16 +0000
Message-ID: <460487.r3445380591@nixpkgs.nixlore.dev>
In-Reply-To: <460487@nixpkgs.nixlore.dev>
References: <460487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460487#pullrequestreview-3445380591
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

Copilot reviewed 2 out of 2 changed files in this pull request and generated no new comments.

Comments suppressed due to low confidence (1)
**pkgs/by-name/st/steamback/package.nix:10**
* The `format = "pyproject"` attribute should be replaced with `pyproject = true` to follow the modern convention used across nixpkgs. All similar packages in `pkgs/by-name/st/` use `pyproject = true` instead of the deprecated `format` attribute.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
