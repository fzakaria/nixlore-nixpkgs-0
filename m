From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wpewebkit: init at 2.50.4
Date: Mon, 02 Feb 2026 15:33:27 +0000
Message-ID: <449108.r3740218461@nixpkgs.nixlore.dev>
In-Reply-To: <449108@nixpkgs.nixlore.dev>
References: <449108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449108#pullrequestreview-3740218461
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR adds the wpewebkit package at version 2.50.4, which is a WebKit port optimized for embedded devices with support for Wayland, hardware acceleration, and multimedia through GStreamer. This complements existing WebKit-related packages in nixpkgs (libwpe, libwpe-fdo, and webkitgtk).

**Changes:**
- Added new wpewebkit package with comprehensive build configuration and tests
- Added eval-exec as a new maintainer to the maintainer list

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 2 comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/wp/wpewebkit/package.nix | New package definition for WPE WebKit with CMake-based build, comprehensive dependencies, pkg-config test, and compilation test |
| maintainers/maintainer-list.nix | Added eval-exec as a new maintainer (properly alphabetically ordered) |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
