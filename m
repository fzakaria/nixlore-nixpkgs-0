From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.libparse-python: refactor and add updateScript
Date: Wed, 11 Feb 2026 20:14:59 +0000
Message-ID: <489522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489522
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Refactor to use finalAttrs for better maintainability.
- Add passthru.updateScript to support automated unstable updates.

## Things done

- Built on platform:
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/489522
base-commit: b807b258cb7ff7bac2f5478d3b880d2bba3fd2a1
