From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop ashalkhakov
Date: Wed, 21 Oct 2026 19:45:07 +0000
Message-ID: <576973.patch.92305e099b44@nixpkgs.nixlore.dev>
In-Reply-To: <576973@nixpkgs.nixlore.dev>
References: <576973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576973/commits/92305e099b44cb41e986778b7dc77f3bb5ec8553
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2016, see https://github.com/NixOS/nixpkgs/issues/576595

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix                       | 6 ------
 pkgs/by-name/gn/gnustep-back/package.nix              | 5 +----
 pkgs/by-name/gn/gnustep-base/package.nix              | 5 +----
 pkgs/by-name/gn/gnustep-gui/package.nix               | 5 +----
 pkgs/by-name/gn/gnustep-libobjc/package.nix           | 5 +----
 pkgs/by-name/gn/gnustep-make/package.nix              | 5 +----
 pkgs/by-name/gn/gnustep-systempreferences/package.nix | 5 +----
 pkgs/by-name/go/gorm/package.nix                      | 5 +----
 pkgs/by-name/gw/gworkspace/package.nix                | 5 +----
 pkgs/by-name/pr/projectcenter/package.nix             | 5 +----
 10 files changed, 9 insertions(+), 42 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b53c3f251ec..2d758f10b8b2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2652,12 +2652,6 @@
     githubId = 91414737;
     keys = [ { fingerprint = "C5C8 4658 CCFD 7E8E 71DE  E933 AF3A E54F C3A3 5C9F"; } ];
   };
-  ashalkhakov = {
-    email = "artyom.shalkhakov@gmail.com";
-    github = "ashalkhakov";
-    githubId = 1270502;
-    name = "Artyom Shalkhakov";
-  };
   ashgillman = {
     email = "gillmanash@gmail.com";
     github = "ashgillman";
diff --git a/pkgs/by-name/gn/gnustep-back/package.nix b/pkgs/by-name/gn/gnustep-back/package.nix
index 0682ff350431..cedd03069e05 100644
--- a/pkgs/by-name/gn/gnustep-back/package.nix
+++ b/pkgs/by-name/gn/gnustep-back/package.nix
@@ -41,10 +41,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     mainProgram = "gpbs";
     homepage = "https://gnustep.github.io/";
     license = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [
-      ashalkhakov
-      dblsaiko
-    ];
+    maintainers = with lib.maintainers; [ dblsaiko ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/gn/gnustep-base/package.nix b/pkgs/by-name/gn/gnustep-base/package.nix
index 9242278746be..ecd362325804 100644
--- a/pkgs/by-name/gn/gnustep-base/package.nix
+++ b/pkgs/by-name/gn/gnustep-base/package.nix
@@ -101,10 +101,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     description = "Implementation of AppKit and Foundation libraries of OPENSTEP and Cocoa";
     homepage = "https://gnustep.github.io/";
     license = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [
-      ashalkhakov
-      dblsaiko
-    ];
+    maintainers = with lib.maintainers; [ dblsaiko ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/gn/gnustep-gui/package.nix b/pkgs/by-name/gn/gnustep-gui/package.nix
index cbeab9b74dc9..45bdf783fc80 100644
--- a/pkgs/by-name/gn/gnustep-gui/package.nix
+++ b/pkgs/by-name/gn/gnustep-gui/package.nix
@@ -30,10 +30,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     description = "GUI class library of GNUstep";
     homepage = "https://gnustep.github.io/";
     license = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [
-      ashalkhakov
-      dblsaiko
-    ];
+    maintainers = with lib.maintainers; [ dblsaiko ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/gn/gnustep-libobjc/package.nix b/pkgs/by-name/gn/gnustep-libobjc/package.nix
index 782f65a4e1b3..d4973ccce986 100644
--- a/pkgs/by-name/gn/gnustep-libobjc/package.nix
+++ b/pkgs/by-name/gn/gnustep-libobjc/package.nix
@@ -29,10 +29,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     description = "Objective-C runtime for use with GNUstep";
     homepage = "https://gnustep.github.io/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      ashalkhakov
-      dblsaiko
-    ];
+    maintainers = with lib.maintainers; [ dblsaiko ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/gn/gnustep-make/package.nix b/pkgs/by-name/gn/gnustep-make/package.nix
index 930b42cc6774..089f4431217c 100644
--- a/pkgs/by-name/gn/gnustep-make/package.nix
+++ b/pkgs/by-name/gn/gnustep-make/package.nix
@@ -42,10 +42,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     description = "Build manager for GNUstep";
     homepage = "https://gnustep.github.io/";
     license = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [
-      ashalkhakov
-      dblsaiko
-    ];
+    maintainers = with lib.maintainers; [ dblsaiko ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/gn/gnustep-systempreferences/package.nix b/pkgs/by-name/gn/gnustep-systempreferences/package.nix
index b7147179f7a6..497377eaaefb 100644
--- a/pkgs/by-name/gn/gnustep-systempreferences/package.nix
+++ b/pkgs/by-name/gn/gnustep-systempreferences/package.nix
@@ -24,10 +24,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     homepage = "https://gnustep.github.io/";
     license = lib.licenses.lgpl2Plus;
     mainProgram = "SystemPreferences";
-    maintainers = with lib.maintainers; [
-      ashalkhakov
-      dblsaiko
-    ];
+    maintainers = with lib.maintainers; [ dblsaiko ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/go/gorm/package.nix b/pkgs/by-name/go/gorm/package.nix
index 64bcb5d2ad07..7275a319f6c8 100644
--- a/pkgs/by-name/go/gorm/package.nix
+++ b/pkgs/by-name/go/gorm/package.nix
@@ -24,10 +24,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     homepage = "https://gnustep.github.io/";
     license = lib.licenses.lgpl2Plus;
     mainProgram = "Gorm";
-    maintainers = with lib.maintainers; [
-      ashalkhakov
-      dblsaiko
-    ];
+    maintainers = with lib.maintainers; [ dblsaiko ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/gw/gworkspace/package.nix b/pkgs/by-name/gw/gworkspace/package.nix
index 852373e609ae..286f00364d51 100644
--- a/pkgs/by-name/gw/gworkspace/package.nix
+++ b/pkgs/by-name/gw/gworkspace/package.nix
@@ -33,10 +33,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     homepage = "https://gnustep.github.io/";
     license = lib.licenses.lgpl2Plus;
     mainProgram = "GWorkspace";
-    maintainers = with lib.maintainers; [
-      ashalkhakov
-      dblsaiko
-    ];
+    maintainers = with lib.maintainers; [ dblsaiko ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/pr/projectcenter/package.nix b/pkgs/by-name/pr/projectcenter/package.nix
index fbc894c6d043..614b9d769746 100644
--- a/pkgs/by-name/pr/projectcenter/package.nix
+++ b/pkgs/by-name/pr/projectcenter/package.nix
@@ -37,10 +37,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     homepage = "https://gnustep.github.io/";
     license = lib.licenses.lgpl2Plus;
     mainProgram = "ProjectCenter";
-    maintainers = with lib.maintainers; [
-      ashalkhakov
-      dblsaiko
-    ];
+    maintainers = with lib.maintainers; [ dblsaiko ];
     platforms = lib.platforms.linux;
   };
 })
