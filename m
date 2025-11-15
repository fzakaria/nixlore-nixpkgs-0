From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gphoto2,gphoto2fs: move gphoto2 and gphoto2fs to pkgs/by-name
Date: Sat, 15 Nov 2025 13:55:37 +0000
Message-ID: <461927.r3468085729@nixpkgs.nixlore.dev>
In-Reply-To: <461927@nixpkgs.nixlore.dev>
References: <461927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461927#pullrequestreview-3468085729
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR migrates the gphoto2 and gphoto2fs packages from `pkgs/applications/misc` to the new `pkgs/by-name` structure, modernizing the package definitions in the process.

- Adopts the `stdenv.mkDerivation (finalAttrs: { ... })` pattern for better self-referencing
- Updates fetcher syntax to use `tag`/`hash` instead of `rev`/`sha256`
- Removes `with lib;` from meta blocks, using explicit qualification instead

### Reviewed Changes

Copilot reviewed 3 out of 3 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/gp/gphoto2/package.nix | Migrated gphoto2 package definition with modernized patterns |
| pkgs/by-name/gp/gphoto2fs/package.nix | Migrated gphoto2fs package definition with modernized patterns |
| pkgs/top-level/all-packages.nix | Removed old callPackage entries for gphoto2 and gphoto2fs |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
