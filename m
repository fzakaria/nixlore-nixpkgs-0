From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] espeak-ng: Fix cross-compiled issues
Date: Thu, 25 Sep 2025 06:40:39 +0000
Message-ID: <445958.r3266005737@nixpkgs.nixlore.dev>
In-Reply-To: <445958@nixpkgs.nixlore.dev>
References: <445958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445958#pullrequestreview-3266005737
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR fixes espeak-ng by updating to a newer unstable version and applying cross-compilation fixes. The primary motivation is to resolve build issues, particularly around cross-platform compilation and the libsonic dependency handling.

- Updates espeak-ng from version 1.52.0 to 1.52.0.1-unstable-2025-09-09
- Removes local libsonic.patch in favor of upstream patch from GitHub commit
- Adds cross-compilation support by providing native espeak-ng for building intonations

### Reviewed Changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/applications/audio/espeak-ng/libsonic.patch | Removes the local patch file completely |
| pkgs/applications/audio/espeak-ng/default.nix | Updates version, source commit, replaces local patch with upstream one, and adds cross-compilation support |

---

**Tip:** Customize your code reviews with copilot-instructions.md. Create the file </NixOS/nixpkgs/new/master/.github?filename=copilot-instructions.md> or learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
