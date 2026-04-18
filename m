From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.2
Date: Sat, 18 Apr 2026 20:00:32 +0000
Message-ID: <511221.r4135000828@nixpkgs.nixlore.dev>
In-Reply-To: <511221@nixpkgs.nixlore.dev>
References: <511221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511221#pullrequestreview-4135000828
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds a new Nixpkgs package for **handy** (handy.computer), distributing the upstream Tauri-based offline speech-to-text desktop app by repackaging the released Debian archive.

**Changes:**
- Introduce `pkgs/by-name/ha/handy/package.nix` to fetch and install the upstream `.deb`, with `autoPatchelfHook` + `wrapGAppsHook3` integration.
- Apply small downstream fixes during install (desktop Categories field; icon directory rename).
- Add a new maintainer entry (`wondermr`) and set the package maintainer accordingly.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/ha/handy/package.nix | New derivation for the Handy `.deb` release, including patchelf/wrapping and desktop/icon adjustments. |
| maintainers/maintainer-list.nix | Adds `wondermr` maintainer record used by the new package. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
