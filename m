From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland, egl-wayland2: update to latest upstream commits
Date: Sat, 18 Jul 2026 09:06:08 +0000
Message-ID: <543165.r4728208173@nixpkgs.nixlore.dev>
In-Reply-To: <543165@nixpkgs.nixlore.dev>
References: <543165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543165#pullrequestreview-4728208173
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates NVIDIA’s EGL Wayland external-platform libraries in Nixpkgs to newer upstream commits using Nixpkgs “unstable” versioning (date-stamped) because the corresponding upstream Meson versions are not yet tagged.

**Changes:**
- `egl-wayland`: bump to commit `a557bed...` and update `version`/`src` pin.
- `egl-wayland2`: bump to commit `b2834a...` and update `version`/`src` pin (switching from tag-based to rev-based fetch).

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/eg/egl-wayland/package.nix | Updates version string and pins `src` to a newer upstream commit + hash. |
| pkgs/by-name/eg/egl-wayland2/package.nix | Updates version string and pins `src` to a newer upstream commit + hash (rev-based fetch). |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
