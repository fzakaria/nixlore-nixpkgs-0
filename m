From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] folly: 2026.07.27.00 -> 2026.09.21.00
Date: Sun, 16 Aug 2026 07:57:21 +0000
Message-ID: <553247.patch.712070c8d4eb@nixpkgs.nixlore.dev>
In-Reply-To: <553247@nixpkgs.nixlore.dev>
References: <553247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553247/commits/712070c8d4eb3eae15729669386cb44c8a04d5c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/folly/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 3d9c776c858b..1b3831982818 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -41,7 +41,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "folly";
-  version = "2026.07.27.00";
+  version = "2026.09.21.00";
 
   # split outputs to reduce downstream closure sizes
   outputs = [
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "folly";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xxS1FU3thl8UA1DzumVEazelISayLioabFjKlXX67Yk=";
+    hash = "sha256-tiXWRGQL9oVN+Ob/lkGYLGSBC2T3LjEq4iSuTtjo67M=";
   };
 
   nativeBuildInputs = [
