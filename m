From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] kdePackages.syntax-highlighting: clean up
Date: Sat, 08 Aug 2026 20:22:38 +0000
Message-ID: <550592.patch.2f7962e459ae@nixpkgs.nixlore.dev>
In-Reply-To: <550592@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592/commits/2f7962e459aee04a57b61503a625654552888450
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/syntax-highlighting/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/kde/frameworks/syntax-highlighting/default.nix b/pkgs/kde/frameworks/syntax-highlighting/default.nix
index 20d9e79c068f..7985dcb95702 100644
--- a/pkgs/kde/frameworks/syntax-highlighting/default.nix
+++ b/pkgs/kde/frameworks/syntax-highlighting/default.nix
@@ -1,5 +1,4 @@
 {
-  lib,
   mkKdeDerivation,
   qtdeclarative,
   qttools,
@@ -13,8 +12,5 @@ mkKdeDerivation {
     qttools
     perl
   ];
-  meta = {
-    mainProgram = "ksyntaxhighlighter6";
-    platforms = lib.platforms.linux ++ lib.platforms.freebsd ++ lib.platforms.darwin;
-  };
+  meta.mainProgram = "ksyntaxhighlighter6";
 }
