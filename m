From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pizauth: fix updateScript; 1.0.8 -> 1.0.9
Date: Sun, 21 Dec 2025 09:51:36 +0000
Message-ID: <472919.r3601626359@nixpkgs.nixlore.dev>
In-Reply-To: <472919@nixpkgs.nixlore.dev>
References: <472919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472919#pullrequestreview-3601626359
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates the pizauth package from version 1.0.8 to 1.0.9 and fixes the updateScript to properly extract version numbers from Git tags.

- Updates package version from 1.0.8 to 1.0.9
- Updates source and cargo hashes for the new version
- Adds version regex to updateScript to handle prefixed tags (`pizauth-X.Y.Z`)

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
