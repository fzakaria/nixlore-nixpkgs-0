From: "Oleksii Shmalko" <rasen.dubi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] maintainers: remove rasendubi from maintainers
Date: Sun, 16 Nov 2025 19:52:44 +0000
Message-ID: <462340.patch.3cffb9cc70a4@nixpkgs.nixlore.dev>
In-Reply-To: <462340@nixpkgs.nixlore.dev>
References: <462340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462340/commits/3cffb9cc70a4c54851f3765d2890f453b47ac488
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                       | 6 ------
 pkgs/applications/editors/jetbrains/bin/ides.json     | 2 +-
 pkgs/applications/window-managers/awesome/default.nix | 1 -
 pkgs/by-name/av/avro-cpp/package.nix                  | 2 +-
 pkgs/by-name/cm/cmocka/package.nix                    | 1 -
 pkgs/by-name/es/escrotum/package.nix                  | 2 +-
 pkgs/by-name/gp/gpsd/package.nix                      | 1 -
 pkgs/by-name/rh/rhythmbox/package.nix                 | 2 +-
 pkgs/by-name/sc/screenkey/package.nix                 | 2 +-
 pkgs/by-name/uc/uclibc-ng/package.nix                 | 4 +---
 pkgs/by-name/xx/xxkb/package.nix                      | 2 +-
 pkgs/by-name/yc/ycmd/package.nix                      | 1 -
 12 files changed, 7 insertions(+), 19 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 166dfd255343..5d7324d03168 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21760,12 +21760,6 @@
     githubId = 11351304;
     name = "Ricardo Ardissone";
   };
-  rasendubi = {
-    email = "rasen.dubi@gmail.com";
-    github = "rasendubi";
-    githubId = 1366419;
-    name = "Alexey Shmalko";
-  };
   raskin = {
     email = "7c6f434c@mail.ru";
     github = "7c6f434c";
diff --git a/pkgs/applications/editors/jetbrains/bin/ides.json b/pkgs/applications/editors/jetbrains/bin/ides.json
index 2c17995dfa3b..60239ac47aaf 100644
--- a/pkgs/applications/editors/jetbrains/bin/ides.json
+++ b/pkgs/applications/editors/jetbrains/bin/ides.json
@@ -96,7 +96,7 @@
     "meta": {
       "isOpenSource": false,
       "description": "IDE for building domain-specific languages from JetBrains",
-      "maintainers": [ "rasendubi" ],
+      "maintainers": [ ],
       "longDescription": "A metaprogramming system which uses projectional editing which allows users to overcome the limits of language parsers, and build DSL editors, such as ones with tables and diagrams.",
       "homepage": "https://www.jetbrains.com/mps/"
     }
diff --git a/pkgs/applications/window-managers/awesome/default.nix b/pkgs/applications/window-managers/awesome/default.nix
index 8988fe5569c3..c313f6ab2ba9 100644
--- a/pkgs/applications/window-managers/awesome/default.nix
+++ b/pkgs/applications/window-managers/awesome/default.nix
@@ -174,7 +174,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [
       lovek323
-      rasendubi
     ];
     platforms = platforms.linux;
   };
diff --git a/pkgs/by-name/av/avro-cpp/package.nix b/pkgs/by-name/av/avro-cpp/package.nix
index df6a4b80d39c..ed40901ee66f 100644
--- a/pkgs/by-name/av/avro-cpp/package.nix
+++ b/pkgs/by-name/av/avro-cpp/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     mainProgram = "avrogencpp";
     homepage = "https://avro.apache.org/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ rasendubi ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/cm/cmocka/package.nix b/pkgs/by-name/cm/cmocka/package.nix
index 2bb7d843df4c..aea798d5f74a 100644
--- a/pkgs/by-name/cm/cmocka/package.nix
+++ b/pkgs/by-name/cm/cmocka/package.nix
@@ -58,7 +58,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
     maintainers = with maintainers; [
       kragniz
-      rasendubi
     ];
   };
 }
diff --git a/pkgs/by-name/es/escrotum/package.nix b/pkgs/by-name/es/escrotum/package.nix
index 15092041d737..7294bad7cb5e 100644
--- a/pkgs/by-name/es/escrotum/package.nix
+++ b/pkgs/by-name/es/escrotum/package.nix
@@ -66,7 +66,7 @@ python3Packages.buildPythonApplication {
     homepage = "https://github.com/Roger/escrotum";
     description = "Linux screen capture using pygtk, inspired by scrot";
     platforms = platforms.linux;
-    maintainers = with maintainers; [ rasendubi ];
+    maintainers = [ ];
     license = licenses.gpl3;
     mainProgram = "escrotum";
   };
diff --git a/pkgs/by-name/gp/gpsd/package.nix b/pkgs/by-name/gp/gpsd/package.nix
index 5713a9bea696..99de18c531dd 100644
--- a/pkgs/by-name/gp/gpsd/package.nix
+++ b/pkgs/by-name/gp/gpsd/package.nix
@@ -153,7 +153,6 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       bjornfor
-      rasendubi
     ];
   };
 }
diff --git a/pkgs/by-name/rh/rhythmbox/package.nix b/pkgs/by-name/rh/rhythmbox/package.nix
index bab589215c2a..99a9b70dd0cc 100644
--- a/pkgs/by-name/rh/rhythmbox/package.nix
+++ b/pkgs/by-name/rh/rhythmbox/package.nix
@@ -127,6 +127,6 @@ stdenv.mkDerivation rec {
     description = "Music playing application for GNOME";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = [ maintainers.rasendubi ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/sc/screenkey/package.nix b/pkgs/by-name/sc/screenkey/package.nix
index 7a6a15c732b5..fca3e6dec892 100644
--- a/pkgs/by-name/sc/screenkey/package.nix
+++ b/pkgs/by-name/sc/screenkey/package.nix
@@ -69,7 +69,7 @@ python3.pkgs.buildPythonApplication rec {
     description = "Screencast tool to display your keys inspired by Screenflick";
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
-    maintainers = [ maintainers.rasendubi ];
+    maintainers = [ ];
     mainProgram = "screenkey";
   };
 }
diff --git a/pkgs/by-name/uc/uclibc-ng/package.nix b/pkgs/by-name/uc/uclibc-ng/package.nix
index 2fe0afaebc95..ef49ca1e12e0 100644
--- a/pkgs/by-name/uc/uclibc-ng/package.nix
+++ b/pkgs/by-name/uc/uclibc-ng/package.nix
@@ -144,9 +144,7 @@ stdenv.mkDerivation (finalAttrs: {
       experimental and need more testing.
     '';
     license = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [
-      rasendubi
-    ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     badPlatforms = lib.platforms.aarch64;
   };
diff --git a/pkgs/by-name/xx/xxkb/package.nix b/pkgs/by-name/xx/xxkb/package.nix
index 9bdf44b85b4d..0160410cdebc 100644
--- a/pkgs/by-name/xx/xxkb/package.nix
+++ b/pkgs/by-name/xx/xxkb/package.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
     description = "Keyboard layout indicator and switcher";
     homepage = "http://xxkb.sourceforge.net/";
     license = licenses.artistic2;
-    maintainers = with maintainers; [ rasendubi ];
+    maintainers = [ ];
     platforms = platforms.linux;
     mainProgram = "xxkb";
   };
diff --git a/pkgs/by-name/yc/ycmd/package.nix b/pkgs/by-name/yc/ycmd/package.nix
index 33ddbdcad837..541d64130a51 100644
--- a/pkgs/by-name/yc/ycmd/package.nix
+++ b/pkgs/by-name/yc/ycmd/package.nix
@@ -135,7 +135,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/ycm-core/ycmd";
     license = licenses.gpl3;
     maintainers = with maintainers; [
-      rasendubi
       lnl7
       mel
       S0AndS0
