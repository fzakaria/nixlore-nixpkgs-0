From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] curtail: 1.15.1 -> 1.16.1
Date: Sun, 17 May 2026 21:02:54 +0000
Message-ID: <521371.patch.ea6306654377@nixpkgs.nixlore.dev>
In-Reply-To: <521371@nixpkgs.nixlore.dev>
References: <521371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521371/commits/ea6306654377cfb614c4108f8939f65601c031c1
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/Huluti/Curtail/releases/tag/1.16.1

diff: https://github.com/Huluti/Curtail/compare/1.15.1...1.16.1
---
 pkgs/by-name/cu/curtail/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/curtail/package.nix b/pkgs/by-name/cu/curtail/package.nix
index d00d1bae75fa..b86c9ad5b7c4 100644
--- a/pkgs/by-name/cu/curtail/package.nix
+++ b/pkgs/by-name/cu/curtail/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   wrapGAppsHook4,
   appstream-glib,
+  blueprint-compiler,
   desktop-file-utils,
   gettext,
   gtk4,
@@ -22,19 +23,20 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "curtail";
-  version = "1.15.1";
+  version = "1.16.1";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "Huluti";
     repo = "Curtail";
     tag = finalAttrs.version;
-    hash = "sha256-NPLixVrlM8i+AWcQ/poYGfBn0t8HOTUTryJf3VXy3lM=";
+    hash = "sha256-vegtuuGyjfr0vJgaGLTkws/BysxHeVod/C9bz8lnJpo=";
   };
 
   nativeBuildInputs = [
     wrapGAppsHook4
     appstream-glib
+    blueprint-compiler
     desktop-file-utils
     gettext
     gtk4
