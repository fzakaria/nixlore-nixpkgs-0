From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ath9k-htc-blobless-firmware-{unstable}: fix cmake 4 error
Date: Thu, 30 Oct 2025 20:39:15 +0000
Message-ID: <457087.r3401551032@nixpkgs.nixlore.dev>
In-Reply-To: <457087@nixpkgs.nixlore.dev>
References: <457087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457087#pullrequestreview-3401551032
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR updates the CMake minimum required version for the ath9k firmware build from 2.6 to 3.10 by patching the CMakeLists.txt file during the build process.

- Adds a `substituteInPlace` command in `postPatch` to replace the outdated CMake minimum version requirement

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
