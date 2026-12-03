From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gildas: 20261101_a -> 20261201_a
Date: Thu, 03 Dec 2026 19:27:46 +0000
Message-ID: <597181.patch.1dd50000c59a@nixpkgs.nixlore.dev>
In-Reply-To: <597181@nixpkgs.nixlore.dev>
References: <597181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597181/commits/1dd50000c59ac1f8bdfb3eab426aec1f60343a0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gildas/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gildas/package.nix b/pkgs/by-name/gi/gildas/package.nix
index 8de2b22a277a..11e56f4034e0 100644
--- a/pkgs/by-name/gi/gildas/package.nix
+++ b/pkgs/by-name/gi/gildas/package.nix
@@ -26,8 +26,8 @@ let
 in
 
 stdenv.mkDerivation rec {
-  srcVersion = "nov26a";
-  version = "20261101_a";
+  srcVersion = "dec26a";
+  version = "20261201_a";
   pname = "gildas";
 
   src = fetchurl {
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
       "http://www.iram.fr/~gildas/dist/gildas-src-${srcVersion}.tar.xz"
       "http://www.iram.fr/~gildas/dist/archive/gildas/gildas-src-${srcVersion}.tar.xz"
     ];
-    hash = "sha256-at99AX3snUISyIhKtPMKi4hmuEpph755PYCRBk9XU6c=";
+    hash = "sha256-EyDUyD9kcGss/ze6Ks+La+xGD8iXXQ56gV7ga2NusXk=";
   };
 
   nativeBuildInputs = [
