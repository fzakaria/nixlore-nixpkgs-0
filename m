From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libbase91: init at 0.2.1
Date: Sat, 28 Mar 2026 22:11:26 +0000
Message-ID: <504512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504512
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add `libbase91`, the basE91 C library.

- **Source**: `src/base91.{c,h}` from [douzebis/base91](https://github.com/douzebis/base91)
- **Outputs**: `libbase91.so`, `libbase91.a`, `base91.h`
- **Man pages**: C API reference (`basE91.3`, `basE91_encode.3`, `basE91_decode.3`, etc.)
- **License**: BSD-3-Clause (Joachim Henke's original C implementation)
- Drop-in replacement for the original reference implementation at <http://base91.sourceforge.net/>

## Test plan

- [x] Built on `x86_64-linux`: `nix-build -A libbase91`
- [x] `ls result/lib/` → `libbase91.a libbase91.so`
- [x] `ls result/include/` → `base91.h`
- [x] `man -l result/share/man/man3/basE91.3`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504512
base-commit: 55eaa7023959524cb03b7c1fda41453043fb01cd
