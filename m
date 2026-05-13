From: "Mutasem-mk4" <Mutasem-mk4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nix-secret-bridge: init at 0.1.0
Date: Wed, 13 May 2026 03:03:11 +0000
Message-ID: <519627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519627
X-GitHub-Login: Mutasem-mk4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds \
ix-secret-bridge\, a CLI tool for decrypting bootstrap secrets such as LUKS keys into tmpfs during installer-oriented workflows. It supports age and sops backends and is designed to be usable alongside disko-based installs.

The NixOS module is intentionally omitted from this nixpkgs PR because module-level disko integration should remain in the upstream flake until the integration surface is ready for nixpkgs review.

- Package added under \pkgs/by-name/ni/nix-secret-bridge/\
- Maintainer added: @Mutasem-mk4
- Basic NixOS VM smoke test added: \
ixos/tests/nix-secret-bridge.nix\
- Release notes updated

Validation performed:

- Nixpkgs PR CI is green.
- Targeted fork workflow built \
ix-build -A nix-secret-bridge\ successfully.
- Targeted fork workflow ran \
ix-build nixos/tests/nix-secret-bridge.nix\ successfully.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/519627
base-commit: e3e0006eabec1296881666016d7d8c90c1adc8ed
