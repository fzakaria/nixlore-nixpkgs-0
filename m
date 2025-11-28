From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: migrate to by-name
Date: Fri, 28 Nov 2025 16:32:12 +0000
Message-ID: <465982.r3519505227@nixpkgs.nixlore.dev>
In-Reply-To: <465982@nixpkgs.nixlore.dev>
References: <465982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465982#pullrequestreview-3519505227
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR migrates Klipper-related packages to the new `by-name` structure, moving package definitions from `all-packages.nix` to individual package files under `pkgs/by-name/kl/`. This refactoring improves package organization and maintainability.

**Key changes:**
- Moved `klipper`, `klipper-firmware`, `klipper-flash`, and `klipper-genconf` package definitions from inline definitions to dedicated package files
- Added default `simulator.cfg` configuration files for both `klipper-firmware` and `klipper-flash` packages
- Removed the package definitions from `pkgs/top-level/all-packages.nix`

### Reviewed changes

Copilot reviewed 2 out of 7 changed files in this pull request and generated 1 comment.

Show a summary per file
| File | Description |
| ---- | ----------- |
| `pkgs/top-level/all-packages.nix` | Removed inline package definitions for klipper-related packages as part of migration to by-name structure |
| `pkgs/by-name/kl/klipper/package.nix` | New standalone package definition for the main Klipper 3D printer firmware |
| `pkgs/by-name/kl/klipper-genconf/package.nix` | New standalone package definition for the Klipper configuration generator tool |
| `pkgs/by-name/kl/klipper-flash/package.nix` | New standalone package definition for the Klipper firmware flashing utility |
| `pkgs/by-name/kl/klipper-flash/simulator.cfg` | Default simulator configuration for klipper-flash package |
| `pkgs/by-name/kl/klipper-firmware/package.nix` | New standalone package definition for building Klipper firmware binaries |
| `pkgs/by-name/kl/klipper-firmware/simulator.cfg` | Default simulator configuration for klipper-firmware package |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
