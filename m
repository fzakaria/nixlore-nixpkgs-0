From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystfel: fix cmake4 error
Date: Thu, 30 Oct 2025 15:28:00 +0000
Message-ID: <457017.r3400248716@nixpkgs.nixlore.dev>
In-Reply-To: <457017@nixpkgs.nixlore.dev>
References: <457017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457017#pullrequestreview-3400248716
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR updates the CMake minimum required version for the CrystalFEL package from 3.0.0 to 3.10 by adding a `postPatch` phase that substitutes the version requirement in the CMakeLists.txt file.

**Key changes:**
- Added a `postPatch` phase to modify the CMake minimum version requirement from 3.0.0 to 3.10

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
