From: "Alejandro Pinar Ruiz" <alejandropinarruiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/87] haskellPackages.spdx: jailbreak for Cabal-syntax 3.14
Date: Tue, 01 Dec 2026 15:29:16 +0000
Message-ID: <596149.patch.95dedeaeb18a@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/95dedeaeb18a4df357e58d075b52943ce2073733
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
