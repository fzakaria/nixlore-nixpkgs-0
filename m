From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokyonight-gtk-theme: init at 2025.10.23
Date: Thu, 06 Aug 2026 13:51:24 +0000
Message-ID: <549881.r4875317138@nixpkgs.nixlore.dev>
In-Reply-To: <549881@nixpkgs.nixlore.dev>
References: <549881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549881#pullrequestreview-4875317138
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR introduces a new Nixpkgs package for the **Tokyonight GTK theme**, packaging the upstream repository at the pinned 2025-10-23 commit and exposing build-time options to select theme/icon variants.

**Changes:**
- Added `tokyonight-gtk-theme` derivation under `pkgs/by-name/`, fetching sources from GitHub at a fixed commit/hash.
- Added enum validation for `colorVariants`, `sizeVariants`, `themeVariants`, `tweakVariants`, and `iconVariants`, and wired these into the upstream install script invocation.
- Added an `unstableGitUpdater` update script passthru for maintenance.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
