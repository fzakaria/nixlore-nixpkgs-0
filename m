From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.bcachefs: fix vmlinux path
Date: Sun, 21 Jun 2026 12:57:32 +0000
Message-ID: <533907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533907
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From PR https://github.com/koverstreet/bcachefs-tools/pull/620

Also enable strictDeps.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/533907
base-commit: 7e6dcb6a0fb4d65c7cb0a9571d02a582b3b87d39
