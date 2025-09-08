From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] haskellPackages: exclude old, broken packages
Date: Mon, 08 Sep 2025 13:03:41 +0000
Message-ID: <441204.patch.94704a07541e@nixpkgs.nixlore.dev>
In-Reply-To: <441204@nixpkgs.nixlore.dev>
References: <441204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204/commits/94704a07541e313463859a75158af50e1c026e50
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Created by maintainers/scripts/haskell/exclude.nu.
---
 .../haskell-modules/configuration-arm.nix     |      7 -
 .../haskell-modules/configuration-common.nix  |    295 -
 .../haskell-modules/configuration-darwin.nix  |     21 -
 .../configuration-hackage2nix/broken.yaml     |   5050 -
 .../configuration-hackage2nix/excluded.json   |   7933 +
 .../transitive-broken.yaml                    |   3120 +-
 .../haskell-modules/configuration-nix.nix     |    171 -
 .../configuration-tensorflow.nix              |     10 -
 .../haskell-modules/hackage-packages.nix      | 330312 +--------------
 pkgs/top-level/all-packages.nix               |     19 -
 pkgs/top-level/release-haskell.nix            |      5 -
 11 files changed, 15810 insertions(+), 331133 deletions(-)

[nixlore: this patch is 8815027 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/haskell-modules/configuration-arm.nix b/pkgs/development/haskell-modules/configuration-arm.nix
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/excluded.json b/pkgs/development/haskell-modules/configuration-hackage2nix/excluded.json
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
diff --git a/pkgs/development/haskell-modules/configuration-tensorflow.nix b/pkgs/development/haskell-modules/configuration-tensorflow.nix
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/94704a07541e313463859a75158af50e1c026e50.patch
