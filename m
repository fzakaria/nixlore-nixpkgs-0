From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/wpa_supplicant: warn about ext: PSKs not working with SAE H2E
Date: Thu, 24 Sep 2026 15:32:56 +0000
Message-ID: <566548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566548
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

## Checklist

- [x] Tested via `nixosTests.wpa_supplicant.*` (existing suite, unmodified, still passes)
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` (not applicable - NixOS module-only change, no package rebuild)
- [x] Tested basic functionality of all binary files (`nix run`) (not applicable - module-only change)
- [x] Determined the impact on package closure size (nothing new built) - N/A
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566548
base-commit: 72b639b8938e03dbda348ff3522ddbf78acd2fce
