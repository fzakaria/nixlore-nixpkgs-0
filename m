From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdsf: remove cargoCheck to fix build failure; 0.10.5 -> 0.10.6
Date: Mon, 08 Sep 2025 17:04:12 +0000
Message-ID: <441230.r3197377415@nixpkgs.nixlore.dev>
In-Reply-To: <441230@nixpkgs.nixlore.dev>
References: <441230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441230#pullrequestreview-3197377415
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

Updates the mdsf package from version 0.10.5 to 0.10.6 and fixes build failures by removing the problematic cargo check phase that was causing test failures.

- Removes extensive checkFlags that were skipping filesystem and dependency-related tests
- Disables cargo tests entirely with `doCheck = false`
- Adds custom installCheckPhase to verify the binary works

---

**Tip:** Customize your code reviews with copilot-instructions.md. Create the file </NixOS/nixpkgs/new/master/.github?filename=copilot-instructions.md> or learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
