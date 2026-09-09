From: "larry0x" <larry0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tailscale-gui: 1.98.5 -> 1.102.3
Date: Wed, 09 Sep 2026 18:21:53 +0000
Message-ID: <561692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561692
X-GitHub-Login: larry0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps the macOS GUI client to the current stable release, matching what pkgs.tailscale.com serves today.

Changelog: https://tailscale.com/changelog#client

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] Tested, as applicable: the derivation builds on aarch64-darwin, and the extracted bundle is `diff -r`-identical to the vendor's own 1.102.3 install running on my machine (menu-bar app, system extension, and bundled CLI all working)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561692
base-commit: c6a96170dd0956b9420a18da716187440b173e9e
