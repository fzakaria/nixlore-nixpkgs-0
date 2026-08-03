From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-generic: init at 0.5.0
Date: Mon, 03 Aug 2026 16:50:50 +0000
Message-ID: <548873.r4846571351@nixpkgs.nixlore.dev>
In-Reply-To: <548873@nixpkgs.nixlore.dev>
References: <548873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548873#pullrequestreview-4846571351
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR introduces a new Nixpkgs package for `xdg-desktop-portal-generic` v0.5.0, a Wayland-focused generic XDG Desktop Portal backend, by adding an initial `buildRustPackage` derivation under `pkgs/by-name`.

**Changes:**
- Added `pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix` packaging `xdg-desktop-portal-generic` v0.5.0 from GitHub.
- Patched upstream service files to use the Nix store `libexec` path and installed portal/dbus/systemd-user unit files.
- Added an `updateScript` passthru and basic metadata (license, maintainer, platforms).

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
