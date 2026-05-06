From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qmk_hid, qmk-udev-rules: update versions, add telometto as maintainer
Date: Wed, 06 May 2026 09:47:30 +0000
Message-ID: <517243.r4235001367@nixpkgs.nixlore.dev>
In-Reply-To: <517243@nixpkgs.nixlore.dev>
References: <517243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517243#pullrequestreview-4235001367
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates QMK-related packages and metadata in nixpkgs by adding a new maintainer entry and refreshing `qmk_hid` / `qmk-udev-rules` to newer upstream releases, aligning the udev-rules package with its dedicated upstream repository.

**Changes:**
- Added `telometto` to `maintainers/maintainer-list.nix` and set as maintainer for relevant QMK packages.
- Updated `qmk-udev-rules` to `0.1.20`, switched source to `qmk/qmk_udev`, and moved install logic to `makeFlags`/default phases.
- Updated `qmk_hid` to `0.1.13` with refreshed source and Cargo hashes.

### Reviewed changes

Copilot reviewed 4 out of 4 changed files in this pull request and generated 2 comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/qm/qmk/package.nix | Add `telometto` as maintainer for `qmk`. |
| pkgs/by-name/qm/qmk-udev-rules/package.nix | Update version/source and adjust install approach; add maintainer. |
| pkgs/by-name/qm/qmk_hid/package.nix | Bump version/hashes and add maintainer. |
| maintainers/maintainer-list.nix | Add new `telometto` maintainer entry. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
