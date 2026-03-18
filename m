From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "triton-llvm: build with BUILD_SHARED_LIBS to reduce output size"
Date: Wed, 18 Mar 2026 20:58:20 +0000
Message-ID: <501146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501146
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#500596

This broke `python3Packages.keras` (tests segfault).
Can you have a quick look into it @LunNova please?

_Originally posted by @GaetanLepage in https://github.com/NixOS/nixpkgs/issues/500596#issuecomment-4085504512_

Unlikely to be quick to work out so revert, investigate, reland / replace later.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/501146
base-commit: 4d1a646424b0abba790b774087e44bef23ebdc39
