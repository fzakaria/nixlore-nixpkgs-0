From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.stylish-haskell: remove since merged patch
Date: Tue, 24 Nov 2026 23:38:26 +0000
Message-ID: <592741.patch.87f4306e4898@nixpkgs.nixlore.dev>
In-Reply-To: <592741@nixpkgs.nixlore.dev>
References: <592741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592741/commits/87f4306e4898b8e2f3ac6af02468b2a0ab95cb21
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d37419d47f4c..a901f38b89ed 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -313,14 +313,6 @@ with haskellLib;
     })
   ] super.hie-bios;
 
-  stylish-haskell = appendPatches [
-    (pkgs.fetchpatch {
-      name = "bump-optparse-applicative.patch";
-      url = "https://github.com/haskell/stylish-haskell/commit/d1bc9bb91a0f9b122f2d4348022ce0fa1566124f.patch";
-      hash = "sha256-kRP4mABb1rlrx4GBPTozOS9fPudSzb36JcTKA8VMhgw=";
-    })
-  ] super.stylish-haskell;
-
   ###########################################
   ### END HASKELL-LANGUAGE-SERVER SECTION ###
   ###########################################
