From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imnodes: unstable-2024-03-12 -> unstable-2025-06-25
Date: Mon, 30 Mar 2026 23:49:18 +0000
Message-ID: <505138.patch.511164afca70@nixpkgs.nixlore.dev>
In-Reply-To: <505138@nixpkgs.nixlore.dev>
References: <505138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505138/commits/511164afca700509b6070de8efd868e266b70254
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imnodes/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/imnodes/package.nix b/pkgs/by-name/im/imnodes/package.nix
index aece5ddd1f37..f00f17e82fc4 100644
--- a/pkgs/by-name/im/imnodes/package.nix
+++ b/pkgs/by-name/im/imnodes/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation {
   pname = "imnodes";
-  version = "unstable-2024-03-12";
+  version = "unstable-2025-06-25";
   outputs = [
     "out"
     "dev"
@@ -22,8 +22,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "Nelarius";
     repo = "imnodes";
-    rev = "8563e1655bd9bb1f249e6552cc6274d506ee788b";
-    hash = "sha256-E7NNCxYq9dyVvutWbpl2a+D2Ap2ErvdYHBDqpX0kb0c=";
+    rev = "b2ec254ce576ac3d42dfb7aef61deadbff8e7211";
+    hash = "sha256-Hdde198chSm3Ii0grEB4imqp7vVu6mYxa1VPZovvb7A=";
   };
   patches = [
     # CMake install rules
