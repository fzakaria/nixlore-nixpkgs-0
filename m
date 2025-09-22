From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pystring: 1.1.3 -> 1.1.4-unstable-2025-06-23
Date: Mon, 22 Sep 2025 20:40:04 +0000
Message-ID: <445327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445327
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pystring to the latest git version.
* A version from git is used instead of `1.1.4`, because `1.1.4` does not support cmake 4.
* The patch that was previously applied is no longer required as the CMakeFile is now available in upstream

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/445327
base-commit: be3c62115010e4c483bbabf3187592568e17372c
