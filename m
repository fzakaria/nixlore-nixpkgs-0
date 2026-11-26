From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskell.packages.ghc914: adjust to Cabal 3.18.1.0 -> 3.18.2.0
Date: Thu, 26 Nov 2026 10:37:03 +0000
Message-ID: <593546.patch.7fe705203cb8@nixpkgs.nixlore.dev>
In-Reply-To: <593546@nixpkgs.nixlore.dev>
References: <593546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593546/commits/7fe705203cb800adfc7c983984db609e8a66f9aa
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index 3e00a3d9b8d8..68e40f7456aa 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -104,7 +104,7 @@ with haskellLib;
   # Cabal 3.18 excludes process 1.6.26.1, which ships with GHC 9.14.1.
   # Use a newer process for Cabal 3.18 and for everything in the
   # cabal-install closure that depends on process directly.
-  Cabal_3_18_1_0 = super.Cabal_3_18_1_0.override {
+  Cabal_3_18_2_0 = super.Cabal_3_18_2_0.override {
     process = self.process_1_6_30_0;
   };
   inherit
