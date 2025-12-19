From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] subconverter: init at 0.9.0-unstable-2025-11-08
Date: Fri, 19 Dec 2025 22:57:24 +0000
Message-ID: <472539.r3600388091@nixpkgs.nixlore.dev>
In-Reply-To: <472539@nixpkgs.nixlore.dev>
References: <472539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472539#pullrequestreview-3600388091
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR introduces three new packages to nixpkgs: `libcron` (a C++ scheduling library), `quickjspp` (a QuickJS C++ wrapper), and `subconverter` (a utility to convert between various subscription formats). These packages form a dependency chain, with `subconverter` depending on both `libcron` and `quickjspp`.

Key changes:
- Added three new package definitions following the `pkgs/by-name` structure
- Configured appropriate update scripts for each package
- Applied a workaround to disable fortify hardening for `subconverter` and a CMake flag workaround for a QuickJS API compatibility issue

### Reviewed changes

Copilot reviewed 3 out of 3 changed files in this pull request and generated 3 comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/li/libcron/package.nix | New package for libcron v1.3.3, a C++ scheduling library using cron formatting |
| pkgs/by-name/qu/quickjspp/package.nix | New package for quickjspp, a C++ wrapper around QuickJS |
| pkgs/by-name/su/subconverter/package.nix | Main package for subconverter subscription format converter with custom installation and configuration handling |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
