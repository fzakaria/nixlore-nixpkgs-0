From: "homek1llua" <homek1llua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nxmgr: init at 1.0.0
Date: Wed, 04 Nov 2026 19:04:59 +0000
Message-ID: <583289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583289
X-GitHub-Login: homek1llua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    ### Summary
    
    - **Package name**: `nxmgr`
    - **Version**: `1.0.0`
    - **Homepage**: https://github.com/homek1llua/nxmgr
    - **License**: MIT
    
    ### Description
    
    `nxmgr` is a fast, declarative command-line package manager for NixOS. It provides standard package management commands (`search`, `install`, `remove`, `list`, `info`, `update`,
    `rollback`) while remaining fully declarative by managing `/etc/nixos/packages.nix` and synchronizing with `nixos-rebuild switch`.
    
    ### Motivation

    Simplifies the day-to-day workflow for users coming from traditional distributions (like Arch or Debian) by automating package additions to configuration files and providing sub-second
    package search via the NixOS search index.

    ### Checklist

    - [x] Package adheres to the `pkgs/by-name` convention.
    - [x] Package builds successfully on `x86_64-linux` (`nix-build -A nxmgr`).
    - [x] Tested execution of commands (`pkg help`, `pkg search`, `nx`).
    - [x] Code is licensed under MIT.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583289
base-commit: aaa1f248d2772e6a792e88b4453d5521c43bd2a9
