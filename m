From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ath9k-htc-blobless-firmware: remove commented-out code for badPlatforms in ath9k firmware
Date: Sun, 09 Nov 2025 18:27:57 +0000
Message-ID: <460108.r3440234136@nixpkgs.nixlore.dev>
In-Reply-To: <460108@nixpkgs.nixlore.dev>
References: <460108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460108#pullrequestreview-3440234136
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR re-enables platform restrictions for the ath9k firmware package by uncommenting the `badPlatforms` attribute that was previously disabled pending resolution of issue #195294.

- Removed block comment markers that were disabling the `badPlatforms` attribute
- Removed the explanatory comment referencing issue #195294

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
