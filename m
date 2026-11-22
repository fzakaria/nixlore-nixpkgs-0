From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [staging-26.11] haskellPackages.mkDerivation: avoid sed-ing missing file
Date: Sun, 22 Nov 2026 18:26:47 +0000
Message-ID: <591808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591808
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses https://github.com/NixOS/nixpkgs/pull/446922#issuecomment-4645499882. It is probably less confusing to handle multiple cabal files even though Cabal only allows one per directory.

(cherry picked from commit 1daa01865357011e54d590d8df48bdf4691905af)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591808
base-commit: fe08e4f8a90a7db0eeaa0916247187cf09ea4c71
