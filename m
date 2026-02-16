From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Mon, 16 Feb 2026 19:40:00 +0000
Message-ID: <491124.r3810255984@nixpkgs.nixlore.dev>
In-Reply-To: <491124@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#pullrequestreview-3810255984
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR adds three package variants of voxtype, a voice-to-text application with push-to-talk support for Wayland compositors. The package supports CPU-only and Vulkan-accelerated modes through different build features.

**Changes:**
- Added voxtype package with configurable acceleration support (CPU or Vulkan)
- Added voxtype-cpu and voxtype-vulkan variants in all-packages.nix
- Referenced ollama package structure for handling acceleration variants

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 4 comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/vo/voxtype/package.nix | Main package definition with acceleration parameter support for CPU and Vulkan modes |
| pkgs/top-level/all-packages.nix | Adds explicit variant definitions for voxtype-cpu and voxtype-vulkan |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
