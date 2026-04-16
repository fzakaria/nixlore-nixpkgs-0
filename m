From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rvgl-launcher: init at 0.1.23.1030a4-rev1
Date: Thu, 16 Apr 2026 10:56:16 +0000
Message-ID: <501666.r4120304349@nixpkgs.nixlore.dev>
In-Reply-To: <501666@nixpkgs.nixlore.dev>
References: <501666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501666#pullrequestreview-4120304349
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds a new Nixpkgs package for **rvgl-launcher** (RVGL launcher + package manager), including an unwrapped Python build and an FHS-wrapped variant intended to support running the actual game in an FHS environment.

**Changes:**
- Introduces `rvgl-launcher-unwrapped` built via `python3Packages.buildPythonApplication` with wxPython and other Python deps.
- Wraps the unwrapped package in `buildFHSEnv` with additional runtime libraries (SDL2, gtk3, etc.) and exposes `passthru.unwrapped`.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
