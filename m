From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] warsow, warsow-engine: drop
Date: Thu, 09 Oct 2025 13:14:39 +0000
Message-ID: <450281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450281
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`warsow` and `warsow-engine` are currently broken and unmaintained, I was able to build it after fixing cmake4 build error and fixing the url for warsow-engine but it doesn't work as it should, likely a segmentation fault error on launch.

Packages last updated 3+ years ago.

- Package drops:
  - [x] pkgs/top-level/aliases.nix entry added.
  - [x] rg ${pname} run and verified to not contain references to this package (outside of aliases.nix, rename.nix, and release notes).
  - [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/450281
base-commit: b20bb7100774e2d39a29f574bbc6caafb269c3ac
