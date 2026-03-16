From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-backgroundremoval: 1.1.13 -> 1.3.7
Date: Mon, 16 Mar 2026 18:10:08 +0000
Message-ID: <494835.r3955735077@nixpkgs.nixlore.dev>
In-Reply-To: <494835@nixpkgs.nixlore.dev>
References: <494835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494835#pullrequestreview-3955735077
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the `obs-backgroundremoval` OBS Studio plugin package in nixpkgs to the latest upstream release and adjusts the Nix derivation to match upstream CMake/build-system changes while preferring nixpkgs-provided dependencies.

**Changes:**
- Bump `obs-backgroundremoval` from `1.1.13` to `1.3.7` and switch the source to `royshil/obs-backgroundremoval` with an updated fixed-output hash.
- Add `pkg-config` to support upstream’s new pkg-config-based dependency discovery.
- Update the CMake preset and add CMake flags to avoid vcpkg triplet issues and prefer system (nixpkgs) ONNXRuntime/OpenCV.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
