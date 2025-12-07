From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pam_pgsql: fix build; unstable-2020-05-05 -> 0-unstable-2025-01-24
Date: Sun, 07 Dec 2025 17:41:53 +0000
Message-ID: <468735.r3549449084@nixpkgs.nixlore.dev>
In-Reply-To: <468735@nixpkgs.nixlore.dev>
References: <468735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468735#pullrequestreview-3549449084
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates the `pam_pgsql` package from an old unstable snapshot (2020-05-05) to a newer one (2025-01-24), fixes build issues, and improves the package configuration.

- Updates to a newer upstream commit with corresponding hash update
- Adds `libpq.pg_config` to fix build configuration
- Adds automatic update script using `unstableGitUpdater`
- Modernizes meta attribute formatting and adds a maintainer

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
