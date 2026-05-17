From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] haskell.packages.ghc914.*rmolu: pick compatible versions
Date: Sun, 17 May 2026 14:03:09 +0000
Message-ID: <521260.patch.c3f4056d8d22@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/c3f4056d8d2217106b38da19eefff3201850c67a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index ed3d6b31be38..2361dd04a649 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -147,6 +147,9 @@ with haskellLib;
     self.HUnit
   ] super.ghc-exactprint_1_14_1_0;
 
+  ormolu = doDistribute self.ormolu_0_8_2_0;
+  fourmolu = doDistribute self.fourmolu_0_20_1_0;
+
   #
   # Test suite issues
   #
