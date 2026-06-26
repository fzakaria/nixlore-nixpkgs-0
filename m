From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-desktop: init at 1.0.21
Date: Fri, 26 Jun 2026 07:17:41 +0000
Message-ID: <535519.r4577465378@nixpkgs.nixlore.dev>
In-Reply-To: <535519@nixpkgs.nixlore.dev>
References: <535519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535519#pullrequestreview-4577465378
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds a new unfree, prebuilt package for the GitHub Copilot Desktop app under `pkgs/by-name`, fetching platform-specific release artifacts from GitHub and installing them for Linux and macOS.

**Changes:**
- Introduces `pkgs/by-name/gi/github-copilot-desktop/package.nix` with Linux (`.deb`) and Darwin (`.tar.gz`) sources for v1.0.9.
- Implements platform-specific install logic (manual `.deb` extraction on Linux; `.app` extraction + symlinks on macOS).
- Adds package metadata (unfree license, supported platforms, main program).

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
