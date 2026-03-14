From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-for-mac: 2.25.22.79 -> 26.8.76
Date: Sat, 14 Mar 2026 03:17:55 +0000
Message-ID: <499740.r3947963906@nixpkgs.nixlore.dev>
In-Reply-To: <499740@nixpkgs.nixlore.dev>
References: <499740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499740#pullrequestreview-3947963906
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the `whatsapp-for-mac` Nix package to a newer upstream release and adjusts both the download URL format and the update script parsing to match the current upstream distribution/appcast behavior.

**Changes:**
- Bump `whatsapp-for-mac` version to `26.8.76` and update the source hash.
- Update the release download URL to use `version=2.${version}` and add `is_buck=true`.
- Change the update script to read `sparkle:shortVersionString` from the appcast instead of parsing the enclosure URL.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
