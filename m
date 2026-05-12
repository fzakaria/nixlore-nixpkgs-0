From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iortcw: 1.51c -> 1.51d
Date: Tue, 12 May 2026 00:39:44 +0000
Message-ID: <518405.r4268361462@nixpkgs.nixlore.dev>
In-Reply-To: <518405@nixpkgs.nixlore.dev>
References: <518405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518405#pullrequestreview-4268361462
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the `iortcw` (Return to Castle Wolfenstein engine) packages to a newer upstream revision corresponding to 1.51d, adjusts build inputs and patching for toolchain/SDL2 portability, and refines how the SP/MP outputs are exposed via wrappers.

**Changes:**
- Bump `iortcw-sp` from 1.51c to 1.51d (new upstream rev/hash).
- Add build dependencies and patches for updated upstream build requirements (e.g., `libvorbis`, `bc`, Makefile substitutions; Darwin enabled).
- Improve packaging structure: explicit `iortcw-mp` pname and reuse wrapper logic from `sp.postInstall` in the combined `iortcw` env.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 2 comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/io/iortcw/sp.nix | Update source/version, add deps and Makefile patches, adjust install/wrapping logic, enable Darwin platforms. |
| pkgs/by-name/io/iortcw/package.nix | Name the MP derivation explicitly and reuse SP wrapper logic in the combined `buildEnv`. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
