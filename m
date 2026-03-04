From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop smironov
Date: Wed, 04 Mar 2026 16:35:56 +0000
Message-ID: <496610.patch.2000ec68c53b@nixpkgs.nixlore.dev>
In-Reply-To: <496610@nixpkgs.nixlore.dev>
References: <496610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496610/commits/2000ec68c53b3d8d0eca7295582d911781444583
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix                             | 6 ------
 pkgs/applications/misc/zathura/wrapper.nix                  | 1 -
 pkgs/applications/science/math/lp_solve/default.nix         | 2 +-
 .../science/misc/openmodelica/combined/default.nix          | 1 -
 .../science/misc/openmodelica/omcompiler/default.nix        | 1 -
 .../science/misc/openmodelica/omedit/default.nix            | 1 -
 .../science/misc/openmodelica/omlibrary/default.nix         | 1 -
 .../science/misc/openmodelica/omparser/default.nix          | 1 -
 .../science/misc/openmodelica/omplot/default.nix            | 1 -
 .../science/misc/openmodelica/omshell/default.nix           | 1 -
 .../science/misc/openmodelica/omsimulator/default.nix       | 1 -
 pkgs/by-name/om/omniorb/package.nix                         | 2 +-
 pkgs/by-name/vi/viewnior/package.nix                        | 1 -
 pkgs/by-name/xk/xkb-switch/package.nix                      | 2 +-
 pkgs/by-name/ya/yad/package.nix                             | 2 +-
 pkgs/by-name/ya/yandex-disk/package.nix                     | 3 +--
 pkgs/development/interpreters/luajit/default.nix            | 1 -
 17 files changed, 5 insertions(+), 23 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index aff362c46d0b..c11b811b9ef6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25080,12 +25080,6 @@
     githubId = 12636891;
     name = "Akhil Indurti";
   };
-  smironov = {
-    email = "grrwlf@gmail.com";
-    github = "sergei-mironov";
-    githubId = 4477729;
-    name = "Sergey Mironov";
-  };
   smissingham = {
     email = "sean@missingham.com";
     github = "smissingham";
diff --git a/pkgs/applications/misc/zathura/wrapper.nix b/pkgs/applications/misc/zathura/wrapper.nix
index 326b0c3fb2ee..616f9c647edd 100644
--- a/pkgs/applications/misc/zathura/wrapper.nix
+++ b/pkgs/applications/misc/zathura/wrapper.nix
@@ -67,7 +67,6 @@ symlinkJoin {
     license = lib.licenses.zlib;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
-      smironov
       TethysSvensson
     ];
     mainProgram = "zathura";
diff --git a/pkgs/applications/science/math/lp_solve/default.nix b/pkgs/applications/science/math/lp_solve/default.nix
index 650c361eb73e..35bd657e7ad3 100644
--- a/pkgs/applications/science/math/lp_solve/default.nix
+++ b/pkgs/applications/science/math/lp_solve/default.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation rec {
     mainProgram = "lp_solve";
     homepage = "https://lpsolve.sourceforge.net";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ smironov ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/applications/science/misc/openmodelica/combined/default.nix b/pkgs/applications/science/misc/openmodelica/combined/default.nix
index c47c24e36d6c..57dfa173cf59 100644
--- a/pkgs/applications/science/misc/openmodelica/combined/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/combined/default.nix
@@ -45,7 +45,6 @@ symlinkJoin {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       balodja
-      smironov
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/applications/science/misc/openmodelica/omcompiler/default.nix b/pkgs/applications/science/misc/openmodelica/omcompiler/default.nix
index 2f8930d943e5..c28d7d7be3f8 100644
--- a/pkgs/applications/science/misc/openmodelica/omcompiler/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/omcompiler/default.nix
@@ -74,7 +74,6 @@ mkOpenModelicaDerivation (
       license = lib.licenses.gpl3Only;
       maintainers = with lib.maintainers; [
         balodja
-        smironov
       ];
       platforms = lib.platforms.linux;
     };
diff --git a/pkgs/applications/science/misc/openmodelica/omedit/default.nix b/pkgs/applications/science/misc/openmodelica/omedit/default.nix
index d77aa018c932..aad694acd3a9 100644
--- a/pkgs/applications/science/misc/openmodelica/omedit/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/omedit/default.nix
@@ -52,7 +52,6 @@ mkOpenModelicaDerivation {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       balodja
-      smironov
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/applications/science/misc/openmodelica/omlibrary/default.nix b/pkgs/applications/science/misc/openmodelica/omlibrary/default.nix
index ed296cd3e7c3..76f6d85b8bb5 100644
--- a/pkgs/applications/science/misc/openmodelica/omlibrary/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/omlibrary/default.nix
@@ -38,7 +38,6 @@ including Modelica Standard Library";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       balodja
-      smironov
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/applications/science/misc/openmodelica/omparser/default.nix b/pkgs/applications/science/misc/openmodelica/omparser/default.nix
index ad9e7aeefd27..3205c8359a3b 100644
--- a/pkgs/applications/science/misc/openmodelica/omparser/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/omparser/default.nix
@@ -28,7 +28,6 @@ suite";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       balodja
-      smironov
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/applications/science/misc/openmodelica/omplot/default.nix b/pkgs/applications/science/misc/openmodelica/omplot/default.nix
index d986f3f37005..9d3bc4ddfbe4 100644
--- a/pkgs/applications/science/misc/openmodelica/omplot/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/omplot/default.nix
@@ -36,7 +36,6 @@ mkOpenModelicaDerivation {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       balodja
-      smironov
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/applications/science/misc/openmodelica/omshell/default.nix b/pkgs/applications/science/misc/openmodelica/omshell/default.nix
index 1af99e1d26ca..8bd7bec280a5 100644
--- a/pkgs/applications/science/misc/openmodelica/omshell/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/omshell/default.nix
@@ -51,7 +51,6 @@ mkOpenModelicaDerivation {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       balodja
-      smironov
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/applications/science/misc/openmodelica/omsimulator/default.nix b/pkgs/applications/science/misc/openmodelica/omsimulator/default.nix
index c63d9b8c19ea..c156bfa14a8c 100644
--- a/pkgs/applications/science/misc/openmodelica/omsimulator/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/omsimulator/default.nix
@@ -41,7 +41,6 @@ mkOpenModelicaDerivation {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       balodja
-      smironov
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/om/omniorb/package.nix b/pkgs/by-name/om/omniorb/package.nix
index 1dfb0c63c69d..4c82dd4c8241 100644
--- a/pkgs/by-name/om/omniorb/package.nix
+++ b/pkgs/by-name/om/omniorb/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
       gpl2Plus
       lgpl21Plus
     ];
-    maintainers = with lib.maintainers; [ smironov ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/vi/viewnior/package.nix b/pkgs/by-name/vi/viewnior/package.nix
index bea5bd52d1f1..ab06f10d4cfb 100644
--- a/pkgs/by-name/vi/viewnior/package.nix
+++ b/pkgs/by-name/vi/viewnior/package.nix
@@ -86,7 +86,6 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl3;
     homepage = "https://siyanpanayotov.com/project/viewnior/";
     maintainers = with lib.maintainers; [
-      smironov
       artturin
     ];
     platforms = lib.platforms.gnu ++ lib.platforms.linux;
diff --git a/pkgs/by-name/xk/xkb-switch/package.nix b/pkgs/by-name/xk/xkb-switch/package.nix
index 88cedbc0cb5d..c2f4c191880f 100644
--- a/pkgs/by-name/xk/xkb-switch/package.nix
+++ b/pkgs/by-name/xk/xkb-switch/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Switch your X keyboard layouts from the command line";
     homepage = "https://github.com/ierton/xkb-switch";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ smironov ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "xkb-switch";
   };
diff --git a/pkgs/by-name/ya/yad/package.nix b/pkgs/by-name/ya/yad/package.nix
index f00413203b78..1eb72440e0b2 100644
--- a/pkgs/by-name/ya/yad/package.nix
+++ b/pkgs/by-name/ya/yad/package.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     license = lib.licenses.gpl3;
     mainProgram = "yad";
-    maintainers = with lib.maintainers; [ smironov ];
+    maintainers = [ ];
     platforms = with lib.platforms; linux;
   };
 })
diff --git a/pkgs/by-name/ya/yandex-disk/package.nix b/pkgs/by-name/ya/yandex-disk/package.nix
index e79b072d1ce5..5323d5d04386 100644
--- a/pkgs/by-name/ya/yandex-disk/package.nix
+++ b/pkgs/by-name/ya/yandex-disk/package.nix
@@ -69,8 +69,7 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "https://help.yandex.com/disk/cli-clients.xml";
     description = "Free cloud file storage service";
-    maintainers = with lib.maintainers; [
-      smironov
+    maintainers = [
     ];
     platforms = [
       "i686-linux"
diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
index 95211f41f6fb..2df24afc2fa3 100644
--- a/pkgs/development/interpreters/luajit/default.nix
+++ b/pkgs/development/interpreters/luajit/default.nix
@@ -177,7 +177,6 @@ stdenv.mkDerivation (finalAttrs: {
       mainProgram = "lua";
       maintainers = with lib.maintainers; [
         thoughtpolice
-        smironov
         vcunat
         lblasc
       ];
