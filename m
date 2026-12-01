From: "Alejandro Pinar Ruiz" <alejandropinarruiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.spdx: jailbreak for Cabal-syntax 3.14
Date: Tue, 01 Dec 2026 13:46:17 +0000
Message-ID: <596114.patch.5947de1c28cc@nixpkgs.nixlore.dev>
In-Reply-To: <596114@nixpkgs.nixlore.dev>
References: <596114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596114/commits/5947de1c28cc15dfb07bc32b6e0d1b07f44af3be
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 95dedeaeb18a4df357e58d075b52943ce2073733)
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7e4840d703b8..e7604c030ae9 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -354,6 +354,10 @@ with haskellLib;
   # https://codeberg.org/fgaz/changelog-d/pulls/27
   changelog-d = doJailbreak super.changelog-d;
 
+  # 2026-12-01: Allow Cabal-syntax 3.14, bundled with GHC 9.12
+  # https://github.com/phadej/spdx/issues/64
+  spdx = doJailbreak super.spdx;
+
   # network < 3.2.8
   # bound only required when running under WINE: https://github.com/haskell/network/issues/604
   iserv-proxy = doJailbreak super.iserv-proxy;
