From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] httpraqt: migrate to by-name
Date: Wed, 03 Dec 2025 23:54:50 +0000
Message-ID: <467648.r3537359577@nixpkgs.nixlore.dev>
In-Reply-To: <467648@nixpkgs.nixlore.dev>
References: <467648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467648#pullrequestreview-3537359577
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR migrates the `httraqt` package from the old organizational structure to the new by-name convention in nixpkgs, moving it from `pkgs/tools/backup/httrack/qt.nix` to `pkgs/by-name/ht/httraqt/package.nix`. The migration also includes an upgrade from version 1.4.9 to 1.4.11 and modernizes the package definition.

Key changes include:
- Upgrading from Qt5 to Qt6
- Updating package version from 1.4.9 to 1.4.11
- Adding `nix-update-script` for automated updates

### Reviewed changes

Copilot reviewed 3 out of 3 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removes the old manual package definition entry |
| pkgs/tools/backup/httrack/qt.nix | Deletes the old package file using Qt5 |
| pkgs/by-name/ht/httraqt/package.nix | Creates new package definition in by-name structure with Qt6 |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
