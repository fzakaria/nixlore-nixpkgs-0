From: "That1LinuxGuy" <mcallen71398@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newelle: fix browser and mcp
Date: Fri, 17 Jul 2026 04:21:37 +0000
Message-ID: <542807.patch.09cfdac38e02@nixpkgs.nixlore.dev>
In-Reply-To: <542807@nixpkgs.nixlore.dev>
References: <542807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542807/commits/09cfdac38e02499e737dc88c9ef764b8ac0efc42
X-GitHub-Login: That1LinuxGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newelle/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ne/newelle/package.nix b/pkgs/by-name/ne/newelle/package.nix
index a63aee43c276..293b66227eec 100644
--- a/pkgs/by-name/ne/newelle/package.nix
+++ b/pkgs/by-name/ne/newelle/package.nix
@@ -12,6 +12,7 @@
   vte-gtk4,
   gsettings-desktop-schemas,
   gtksourceview5,
+  glib-networking,
   webkitgtk_6_0,
   lsb-release,
   bash,
@@ -54,11 +55,13 @@ python3Packages.buildPythonApplication {
     gsettings-desktop-schemas
     gtksourceview5
     webkitgtk_6_0
+    glib-networking
   ];
 
   dependencies = with python3Packages; [
     pygobject3
     libxml2
+    cssselect
     pydub
     gtts
     speechrecognition
@@ -75,6 +78,7 @@ python3Packages.buildPythonApplication {
     llama-index-readers-file
     google-genai
     anthropic
+    mcp
   ];
 
   strictDeps = true;
