From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openroad: fix linker error and boost compatibility
Date: Fri, 27 Feb 2026 12:17:03 +0000
Message-ID: <494794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494794
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Disable CutGTests to bypass a linker error caused by missing ord::OpenRoad symbols in the test target (upstream issue 9563).
- Add fetchpatch to fix compatibility issues with newer Boost versions.

## Things done

- Built on platform:
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/494794
base-commit: 958828dbbef3c203a7bfe6f371be68933d7fd2b1
