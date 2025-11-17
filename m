From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmus: migrate to pkgs/by-name, update dependencies
Date: Mon, 17 Nov 2025 01:27:17 +0000
Message-ID: <462434.r3470659780@nixpkgs.nixlore.dev>
In-Reply-To: <462434@nixpkgs.nixlore.dev>
References: <462434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462434#pullrequestreview-3470659780
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR modernizes the cmus package by migrating it to the `pkgs/by-name` structure and updating its dependencies and coding conventions.

- Migrated from `pkgs/applications/audio/cmus/default.nix` to `pkgs/by-name/cm/cmus/package.nix`
- Updated dependencies to use `libjack2` and `ffmpeg_7`
- Adopted modern Nix patterns including `finalAttrs` style and `tag` instead of `rev`

### Reviewed Changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed the cmus package entry as it's now auto-discovered from pkgs/by-name |
| pkgs/by-name/cm/cmus/package.nix | Migrated and modernized cmus package with updated dependencies and coding conventions |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
