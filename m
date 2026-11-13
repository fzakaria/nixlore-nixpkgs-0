From: "Korvox" <Korvox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.psutil: Always disable test_heap_info test
Date: Fri, 13 Nov 2026 04:52:02 +0000
Message-ID: <587509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587509
X-GitHub-Login: Korvox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #587434

 "test_heap_info" can also fail on x86_64 with the right hardening and arch targets and this disables it on x86_64, was already disabled everywhere else.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587509
base-commit: 8fcd40cb467b09c88de3067d4d279db28e647e43
