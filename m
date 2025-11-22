From: "clerie" <git@clerie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cambalache: 0.94.1 -> 0.99.3
Date: Sat, 22 Nov 2025 19:19:26 +0000
Message-ID: <464076.patch.478905061ab6@nixpkgs.nixlore.dev>
In-Reply-To: <464076@nixpkgs.nixlore.dev>
References: <464076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464076/commits/478905061ab6258d34bcb726e5c2c8d87174af4f
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cambalache/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cambalache/package.nix b/pkgs/by-name/ca/cambalache/package.nix
index 0e10ba9b654e..984ea63e4c20 100644
--- a/pkgs/by-name/ca/cambalache/package.nix
+++ b/pkgs/by-name/ca/cambalache/package.nix
@@ -15,6 +15,7 @@
   gtksourceview5,
   libadwaita,
   libhandy,
+  libxml2,
   webkitgtk_4_1,
   webkitgtk_6_0,
   nix-update-script,
@@ -23,7 +24,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "cambalache";
-  version = "0.94.1";
+  version = "0.99.3";
   pyproject = false;
 
   # Did not fetch submodule since it is only for tests we don't run.
@@ -32,7 +33,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "jpu";
     repo = "cambalache";
     tag = version;
-    hash = "sha256-dX9YiBCBG/ALWX0W1CjvdUlOCQ6UulnQCiYUscRMKWk=";
+    hash = "sha256-1X7fXYSIXoj8qhQLIfz2gMrCnNBZ7OJCeMykBSpnYD4=";
   };
 
   nativeBuildInputs = [
@@ -60,6 +61,7 @@ python3.pkgs.buildPythonApplication rec {
     # For extra widgets support.
     libadwaita
     libhandy
+    libxml2
     casilda
   ];
 
@@ -88,6 +90,7 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://gitlab.gnome.org/jpu/cambalache";
     description = "RAD tool for GTK 4 and 3 with data model first philosophy";
     mainProgram = "cambalache";
+    maintainers = with lib.maintainers; [ clerie ];
     teams = [ lib.teams.gnome ];
     license = with lib.licenses; [
       lgpl21Only # Cambalache
