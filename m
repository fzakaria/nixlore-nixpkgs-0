From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ni: 23.3.1 -> 25.0.0
Date: Thu, 14 Aug 2025 13:56:18 +0000
Message-ID: <433663.r3120705391@nixpkgs.nixlore.dev>
In-Reply-To: <433663@nixpkgs.nixlore.dev>
References: <433663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433663#pullrequestreview-3120705391
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR updates the `ni` package from version 23.3.1 to 25.0.0, upgrading the package manager dependency from pnpm_9 to pnpm_10 and updating associated hashes. The update also removes a post-install step that was previously cleaning up node_modules.

- Updates ni from 23.3.1 to 25.0.0
- Upgrades pnpm dependency from version 9 to version 10
- Removes post-install node_modules cleanup step

---

**Tip:** Customize your code reviews with copilot-instructions.md. Create the file </NixOS/nixpkgs/new/master/.github?filename=copilot-instructions.md> or learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
