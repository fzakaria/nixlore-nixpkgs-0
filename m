From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] evil-winrm: 3.7 -> 4.1
Date: Mon, 28 Sep 2026 08:49:27 +0000
Message-ID: <567783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567783
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update evil-winrm from 3.7 to 4.1.

Replaces #548990
- adds bad3r as maintainer and 
- run `nix-update-script` before `bundlerUpdateScript` so `maintainers/scripts/update.nix` bumps the tag first and then relocks the gem
- - v4.1 declares `readline-ext` for remote path completion on Ruby 3.3 and newer. Its C extension needs libreadline, so `ruby/gem-config` gains an entry for it.

## Things done

- Built on platform:
  - [x] x86_64-linux
- [x] Tested basic functionality of the binary.
- [x] Fits CONTRIBUTING.md and pkgs/README.md.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567783
base-commit: 31d68abfc53156b499465df4b88fc79dc89bb922
