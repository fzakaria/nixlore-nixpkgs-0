From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.gi-gtk-hs: Fix build
Date: Sun, 12 Oct 2025 14:45:06 +0000
Message-ID: <451363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451363
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is for merging into PR #445213.

An override is added `gi-gtk-hs` to patch the Cabal file build-depends.

The upstream issue is haskell-gi/haskell-gi#478.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/451363
base-commit: 02f034d4c6b9f10e1459363b01c4d6b6fb2b4394
