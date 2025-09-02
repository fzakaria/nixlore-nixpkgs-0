From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freerdp: 3.17.0 -> 3.17.1
Date: Tue, 02 Sep 2025 12:41:19 +0000
Message-ID: <439534.patch.5f4214d90186@nixpkgs.nixlore.dev>
In-Reply-To: <439534@nixpkgs.nixlore.dev>
References: <439534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439534/commits/5f4214d901866ecd070908a5d322a00784aea54e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/FreeRDP/FreeRDP/compare/3.17.0...3.17.1
---
 pkgs/by-name/fr/freerdp/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index 57621f3c5704..43be3212d56a 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -63,13 +63,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freerdp";
-  version = "3.17.0";
+  version = "3.17.1";
 
   src = fetchFromGitHub {
     owner = "FreeRDP";
     repo = "FreeRDP";
-    rev = finalAttrs.version;
-    hash = "sha256-86RbzRgC93ZOt3MHRKJIRklEuyCQs6tHff5jk++yFok=";
+    tag = finalAttrs.version;
+    hash = "sha256-KAlxpoGOqvHTqKkb/yMrquSckFfMXgbEfxr2IuLPZFQ=";
   };
 
   postPatch = ''
@@ -191,8 +191,7 @@ stdenv.mkDerivation (finalAttrs: {
   );
 
   passthru.tests = {
-    inherit remmina;
-    inherit gnome-remote-desktop;
+    inherit remmina gnome-remote-desktop;
   };
 
   meta = {
