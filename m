From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdsf: remove cargoCheck to fix build failure; 0.10.5 -> 0.10.6
Date: Mon, 08 Sep 2025 17:22:54 +0000
Message-ID: <441230.r3197435116@nixpkgs.nixlore.dev>
In-Reply-To: <441230@nixpkgs.nixlore.dev>
References: <441230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441230#pullrequestreview-3197435116
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR fixes a build failure in the mdsf package by removing problematic cargo checks and updates the package from version 0.10.5 to 0.10.6. The primary change is removing the extensive list of test skips in favor of disabling checks entirely to resolve build issues.

- Bumped version from 0.10.5 to 0.10.6
- Removed cargoCheck configuration that was causing build failures
- Simplified test handling by disabling checks completely

---

**Tip:** Customize your code reviews with copilot-instructions.md. Create the file </NixOS/nixpkgs/new/master/.github?filename=copilot-instructions.md> or learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
