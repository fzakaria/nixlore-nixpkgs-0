From: "val-mzn" <val-mzn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Update/code cursor
Date: Sun, 09 Nov 2025 07:53:19 +0000
Message-ID: <459995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459995
X-GitHub-Login: val-mzn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR updates the code-cursor package from version 2.0.64 to 2.0.69.

Changes:
*Cursor version*: 2.0.64 → 2.0.69
*VSCode base version*: 1.99.3 → 1.105.0
*Updated download URLs and hashes for all platforms*:
- x86_64-linux: Updated URL commit hash and SHA256 hash
- aarch64-linux: Updated URL commit hash and SHA256 hash
- x86_64-darwin: Updated URL commit hash and SHA256 hash
- aarch64-darwin: Updated URL commit hash (different from other platforms) and SHA256 hash

Testing:
- ✅ x86_64-linux: Successfully built and tested locally
- Build completed without errors
- Binary launches correctly
- Version verification passed
⚠️ Other platforms (aarch64-linux, x86_64-darwin, aarch64-darwin): not tested locally, but:
- URLs are accessible
- SHA256 hashes are valid and verified

---
GitHub: https://github.com/NixOS/nixpkgs/pull/459995
base-commit: 89b27391644e815af3b391cf05457d7de34ab441
