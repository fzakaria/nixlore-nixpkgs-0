From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbutils: 018 -> 019
Date: Thu, 08 Jan 2026 06:10:25 +0000
Message-ID: <477979.r3637846869@nixpkgs.nixlore.dev>
In-Reply-To: <477979@nixpkgs.nixlore.dev>
References: <477979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477979#pullrequestreview-3637846869
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates the usbutils package from version 018 to 019, including necessary adjustments to patches to accommodate upstream changes.

- Updated usbutils version from 018 to 019 with corresponding source hash
- Rebased fix-paths.patch to handle upstream addition of a new fallback USB ID path
- Updated Darwin patch URL from deprecated formula-patches repository to homebrew-core

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/us/usbutils/package.nix | Updated version to 019, source hash, and Darwin patch URL to homebrew-core |
| pkgs/by-name/us/usbutils/fix-paths.patch | Rebased patch to accommodate upstream addition of `/usr/share/misc/usb.ids` fallback path |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
