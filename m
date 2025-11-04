From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop robberer
Date: Tue, 04 Nov 2025 09:11:29 +0000
Message-ID: <458390.patch.aec0f170116a@nixpkgs.nixlore.dev>
In-Reply-To: <458390@nixpkgs.nixlore.dev>
References: <458390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458390/commits/aec0f170116a04b9b1d5a9f06f7ea06a0a8edc39
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                            | 6 ------
 pkgs/applications/science/electronics/fritzing/default.nix | 1 -
 pkgs/by-name/cl/clamav/package.nix                         | 1 -
 pkgs/by-name/mr/mrtg/package.nix                           | 2 +-
 pkgs/by-name/xs/xsnow/package.nix                          | 5 +----
 pkgs/development/embedded/arduino/arduino-core/default.nix | 1 -
 6 files changed, 2 insertions(+), 14 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 22aaf1a37061..46207e1f6e12 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22251,12 +22251,6 @@
     githubId = 580474;
     name = "Carsten Rohrbach";
   };
-  robberer = {
-    email = "robberer@freakmail.de";
-    github = "robberer";
-    githubId = 6204883;
-    name = "Longrin Wischnewski";
-  };
   robbiebuxton = {
     email = "robbiesbuxton@gmail.com";
     github = "robbiebuxton";
diff --git a/pkgs/applications/science/electronics/fritzing/default.nix b/pkgs/applications/science/electronics/fritzing/default.nix
index 3977ac1249f2..a29d86d50d1f 100644
--- a/pkgs/applications/science/electronics/fritzing/default.nix
+++ b/pkgs/applications/science/electronics/fritzing/default.nix
@@ -137,7 +137,6 @@ stdenv.mkDerivation {
       cc-by-sa-30
     ];
     maintainers = with lib.maintainers; [
-      robberer
       muscaln
       iedame
     ];
diff --git a/pkgs/by-name/cl/clamav/package.nix b/pkgs/by-name/cl/clamav/package.nix
index 92ff9ed70751..dae903c01b7d 100644
--- a/pkgs/by-name/cl/clamav/package.nix
+++ b/pkgs/by-name/cl/clamav/package.nix
@@ -82,7 +82,6 @@ stdenv.mkDerivation rec {
     description = "Antivirus engine designed for detecting Trojans, viruses, malware and other malicious threats";
     license = licenses.gpl2Only;
     maintainers = with maintainers; [
-      robberer
       qknight
       globin
     ];
diff --git a/pkgs/by-name/mr/mrtg/package.nix b/pkgs/by-name/mr/mrtg/package.nix
index 9c5e89f7bd74..f577a7d20f35 100644
--- a/pkgs/by-name/mr/mrtg/package.nix
+++ b/pkgs/by-name/mr/mrtg/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     description = "Multi Router Traffic Grapher";
     homepage = "https://oss.oetiker.ch/mrtg/";
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ robberer ];
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/by-name/xs/xsnow/package.nix b/pkgs/by-name/xs/xsnow/package.nix
index 00cfea9b55da..7d1976febc9d 100644
--- a/pkgs/by-name/xs/xsnow/package.nix
+++ b/pkgs/by-name/xs/xsnow/package.nix
@@ -47,10 +47,7 @@ stdenv.mkDerivation rec {
     changelog = "https://ratrabbit.nl/ratrabbit/xsnow/changelog/index.html";
     downloadPage = "https://ratrabbit.nl/ratrabbit/xsnow/downloads/index.html";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
-      robberer
-      griffi-gh
-    ];
+    maintainers = with maintainers; [ griffi-gh ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/development/embedded/arduino/arduino-core/default.nix b/pkgs/development/embedded/arduino/arduino-core/default.nix
index 7f62463ceba9..3865d1d0308f 100644
--- a/pkgs/development/embedded/arduino/arduino-core/default.nix
+++ b/pkgs/development/embedded/arduino/arduino-core/default.nix
@@ -288,7 +288,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [
       antono
       auntie
-      robberer
       bjornfor
       bergey
     ];
