From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] newsraft: 0.37 -> 0.38
Date: Wed, 07 Oct 2026 09:09:40 +0000
Message-ID: <571227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571227
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://codeberg.org/newsraft/newsraft/releases/tag/newsraft-0.38

Bugfix release (pager position reset, tab-indented lines drifting in the HTML pager, terminal resize detection) plus a new `toggle-read-menu` action.

Version and hash were bumped with `nix-update`. I used Claude Code (claude-opus-5-5) to drive the update and to write this description; I reviewed the diff and tested the resulting binary myself with my own feeds.

Also built on aarch64-linux (Raspberry Pi 4) and checked there that `-e reload-all` fetches a real feed.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571227
base-commit: e8e3eaf8a484e2a23b8cfe5d5a452ce5f640d245
