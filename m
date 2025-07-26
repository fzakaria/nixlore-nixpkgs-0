From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xtf: 0-unstable-2025-05-19 -> 0-unstable-2025-07-24
Date: Sat, 26 Jul 2025 00:02:53 +0000
Message-ID: <428475.patch.ef746fa55742@nixpkgs.nixlore.dev>
In-Reply-To: <428475@nixpkgs.nixlore.dev>
References: <428475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428475/commits/ef746fa55742daa3ef3974c422e4505b7e7ad07f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xt/xtf/package.nix b/pkgs/by-name/xt/xtf/package.nix
index 9bcf4cb8c823..e7d1f2c9ac6c 100644
--- a/pkgs/by-name/xt/xtf/package.nix
+++ b/pkgs/by-name/xt/xtf/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation {
   pname = "xtf";
-  version = "0-unstable-2025-05-19";
+  version = "0-unstable-2025-07-24";
 
   outputs = [
     "out" # xtf-runner and test suite.
@@ -20,8 +20,8 @@ stdenv.mkDerivation {
 
   src = fetchgit {
     url = "https://xenbits.xenproject.org/git-http/xtf.git";
-    rev = "419daf21e0685a1c9ca519bb744f4aadf992e007";
-    hash = "sha256-yCBEUd+0c6D5InoO67p1Ip1bi8qpwPG9CKQtXN7pDIg=";
+    rev = "1f7323571e7be793a2f969eaf95273564f323b0d";
+    hash = "sha256-cqechUi+UbrvNni9wryxWCtXw2+rDGfqpq0DE4INlPw=";
   };
 
   nativeBuildInputs =
