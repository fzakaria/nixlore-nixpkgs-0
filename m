From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3-mixer: init at 3.2.0
Date: Fri, 03 Apr 2026 07:09:40 +0000
Message-ID: <506227.r4054583450@nixpkgs.nixlore.dev>
In-Reply-To: <506227@nixpkgs.nixlore.dev>
References: <506227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506227#pullrequestreview-4054583450
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds a new Nixpkgs package definition for **sdl3-mixer** (SDL3_mixer) pinned to upstream **3.2.0**, enabling a system-library (non-vendored) build with common codec/MIDI backends.

**Changes:**
- Introduces `pkgs/by-name/sd/sdl3-mixer/package.nix` for SDL3_mixer 3.2.0.
- Configures CMake to disable vendoring and prefer system codec libraries.
- Adds an update script and a `pkg-config` metadata test; patches timidity config path to avoid `/etc` usage.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
