From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drum-machine: 1.5.0 -> 2.2.0
Date: Mon, 19 Jan 2026 17:48:24 +0000
Message-ID: <481715.patch.91acbda3d22b@nixpkgs.nixlore.dev>
In-Reply-To: <481715@nixpkgs.nixlore.dev>
References: <481715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481715/commits/91acbda3d22be325b3234a97438153a1981506d0
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drum-machine/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/drum-machine/package.nix b/pkgs/by-name/dr/drum-machine/package.nix
index ba6d620b669c..d916e44fcca2 100644
--- a/pkgs/by-name/dr/drum-machine/package.nix
+++ b/pkgs/by-name/dr/drum-machine/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   appstream,
+  blueprint-compiler,
   desktop-file-utils,
   fetchFromGitHub,
   glib,
@@ -18,20 +19,21 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "drum-machine";
-  version = "1.5.0";
+  version = "2.2.0";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "Revisto";
     repo = "drum-machine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F3h3BxLNkJq0jpfNOGcTbckpc8CksyA3Bc8GNKviB+I=";
+    hash = "sha256-CBDRoUD4kvbqkyUzxmPEcbW4UJLycRAYC4s40fZ0xYY=";
   };
 
   strictDeps = true;
 
   nativeBuildInputs = [
     appstream
+    blueprint-compiler
     desktop-file-utils
     glib
     gobject-introspection
