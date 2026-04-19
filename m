From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Sun, 19 Apr 2026 19:23:05 +0000
Message-ID: <511524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strip setup.json build artifacts from library outputs. These are produced per-module during compilation and not included in upstream cache distributions (https://github.com/NixOS/nixpkgs/issues/510957).

Pre-build static library for batteries so downstream executables can link against it.

Refactor `update.sh` to pin each dependency to the rev from mathlib's `lake-manifest.json`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/511524
base-commit: 03655c1eef6d1bfe4f5cce1d128b1b300ac55742
