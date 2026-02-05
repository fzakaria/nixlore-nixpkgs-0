From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] abc-verifier, yosys, openroad: use external abc-verifier
Date: Thu, 05 Feb 2026 17:37:52 +0000
Message-ID: <487363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487363
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is already abc-verifier in Nix, no need to duplicate it here.

## Things done

- Built on platform:
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/487363
base-commit: 78b5d9438362f3a3417dad31df469509516c4f4f
