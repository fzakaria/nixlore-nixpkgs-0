From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compress-pptx: init at 1.3.1
Date: Wed, 18 Mar 2026 16:47:29 +0000
Message-ID: <496652.r3969340924@nixpkgs.nixlore.dev>
In-Reply-To: <496652@nixpkgs.nixlore.dev>
References: <496652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496652#pullrequestreview-3969340924
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds a new Nixpkgs package for `compress-pptx` (v1.3.0), a Python CLI tool to compress PPTX/POTX files by converting embedded PNG/TIFF images to JPEG.

**Changes:**
- Introduces `pkgs/by-name/co/compress-pptx/package.nix` using `python3Packages.buildPythonApplication`.
- Declares Python dependencies (`ffmpeg-progress-yield`, `tqdm`) and runtime tools (`ffmpeg`, `imagemagick`).
- Applies a `postPatch` substitution to relax the upstream `uv_build` version constraint in `pyproject.toml`.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.

You can also share your feedback on Copilot code review. [Take the survey](https://www.surveymonkey.com/r/XP6L3XJ).
