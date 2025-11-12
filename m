From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hushboard: use --replace-fail in postPatch substitutions
Date: Wed, 12 Nov 2025 02:26:30 +0000
Message-ID: <460837.r3451019819@nixpkgs.nixlore.dev>
In-Reply-To: <460837@nixpkgs.nixlore.dev>
References: <460837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460837#pullrequestreview-3451019819
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR improves the robustness of the hushboard package build process by replacing `--replace` with `--replace-fail` in postPatch substitutions. This ensures that the build will fail early if the expected strings are not found, rather than silently continuing with potentially broken substitutions.

**Key changes:**
- Updated `substituteInPlace` commands to use `--replace-fail` flag instead of `--replace`
- Applied to both hushboard/_pulsectl.py and hushboard.desktop file substitutions

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
