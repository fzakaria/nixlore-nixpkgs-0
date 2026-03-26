From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] librelane: 3.0.0rc1 -> 3.0.0
Date: Thu, 26 Mar 2026 09:47:17 +0000
Message-ID: <503691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503691
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🛠️ Summary of Changes
1. magic-vlsi: 8.3.602 → 8.3.628
    Version Bump: Updated the source to the latest stable revision.
    Hardening Bypass: Added hardeningDisable = [ "fortify" ]; to the Nix derivation.
    Source Integrity: Updated the fetchFromGitHub hash to match the 8.3.628 tag.

2. librelane: 3.0.0rc1 → 3.0.0
    Stable Release: Transitioned the package from the release candidate to the formal 3.0.0 stable version.
    Hash Update: Refreshed the SHA256 to align with the new upstream release tag.

https://github.com/librelane/librelane/releases/tag/3.0.0
https://github.com/librelane/librelane/blob/3.0.0/Changelog.md

https://github.com/RTimothyEdwards/magic/releases/tag/8.3.628

Added hardeningDisable to fix failure in "librelane --smoke-test"

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Ran in nix-shell and made sure "librelane --smoke-test" passes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/503691
base-commit: 30cc6304b393a33835cf2aebd114d690b6198a6b
