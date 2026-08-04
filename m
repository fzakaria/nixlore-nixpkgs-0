From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inspectrum: build on darwin
Date: Tue, 04 Aug 2026 23:21:07 +0000
Message-ID: <489260.r4859738575@nixpkgs.nixlore.dev>
In-Reply-To: <489260@nixpkgs.nixlore.dev>
References: <489260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489260#pullrequestreview-4859738575
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates the `inspectrum` Nix package to run on Darwin by adjusting the Mach-O load command for `libliquid` after the build, and expanding the declared supported platforms accordingly.

**Changes:**
- Add a Darwin-only `postFixup` step that uses `install_name_tool` to rewrite the `libliquid.dylib` reference to the Nix store path.
- Extend `meta.platforms` to include Darwin in addition to Linux.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
