From: "mrdavidlaing" <mrdavidlaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnucobol: add meta.mainProgram
Date: Mon, 22 Dec 2025 14:11:58 +0000
Message-ID: <473297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473297
X-GitHub-Login: mrdavidlaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

  - Add `meta.mainProgram = "cobc"` to the gnucobol package

  The COBOL compiler `cobc` is the primary executable provided by gnucobol,
  making it the appropriate value for `mainProgram` per nixpkgs guidelines.

  ## Checklist

  - [x] Tested using sandboxing (nix-instantiate evaluates successfully)
  - Built on platform:
       - [x] aarch64-darwin
  - [x] Tested compilation of all pkgs that depend on this change using `nixpkgs-review`
    ```
    --------- Report for 'aarch64-darwin' ---------
    4 packages built:
    gnucobol gnucobol.bin gnucobol.dev gnucobol.lib
    ```
  - [x] Tested execution of all binary files (N/A - meta-only change)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/473297
base-commit: 7038114bb336cce45301ab6b3c7ec0f65058522e
