From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rpi-imager: support aarch64-darwin
Date: Fri, 13 Mar 2026 23:00:13 +0000
Message-ID: <499700.r3947353893@nixpkgs.nixlore.dev>
In-Reply-To: <499700@nixpkgs.nixlore.dev>
References: <499700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499700#pullrequestreview-3947353893
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds macOS (including `aarch64-darwin`) support for the `rpi-imager` Nix package, while keeping Linux-only wrapping behavior Linux-scoped and preserving `nix-update` support.

**Changes:**
- Adjusts build/wrapping hooks to work on Darwin (Qt app bundle + Nix-native Qt wrapping, Linux-only `wrapGAppsHook4`).
- Patches upstream macOS packaging steps to avoid `macdeployqt` under Nix.
- Adds Darwin-specific CMake flags to help toolchain and `liblzma` detection, and refines the fake `git` shim to satisfy more probes.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
