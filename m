From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rumno: update to 0-unstable-2026-02-13
Date: Fri, 13 Feb 2026 21:28:35 +0000
Message-ID: <490227.patch.60c1b3c76ab5@nixpkgs.nixlore.dev>
In-Reply-To: <490227@nixpkgs.nixlore.dev>
References: <490227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490227/commits/60c1b3c76ab599bf9de9e174eb8b0a921a3dbb93
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rumno/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ru/rumno/package.nix b/pkgs/by-name/ru/rumno/package.nix
index 561627b2bdb8..08809b841b77 100644
--- a/pkgs/by-name/ru/rumno/package.nix
+++ b/pkgs/by-name/ru/rumno/package.nix
@@ -7,6 +7,7 @@
   gdk-pixbuf,
   glib,
   gtk3,
+  gtk-layer-shell,
   cairo,
   atk,
   pango,
@@ -16,16 +17,16 @@
 
 rustPlatform.buildRustPackage {
   pname = "rumno";
-  version = "0-unstable-2025-08-13";
+  version = "0-unstable-2026-02-13";
 
   src = fetchFromGitLab {
     owner = "ivanmalison";
     repo = "rumno";
-    rev = "a70bf6f05976b07ae5fdced2ab80d2b9e684fb92";
-    hash = "sha256-reJIYlTR6fI42EcYGwb5BmEPVtls+s1+mFd7/34oXBw=";
+    rev = "89b3df9f1e1a00418b2bf41f6de392956f1425b5";
+    hash = "sha256-vR6+dNq0sdVtzdBL6GTzqAhl0fE6ulF6UCqIH1fSte4=";
   };
 
-  cargoHash = "sha256-z9nGePcVc+RPSMPb7CAPOfUMoVlP1MKo57aVFkd1DmE=";
+  cargoHash = "sha256-1FyDMdOO7m6y2oX/+VH5LxBwimz7fXM59eOeiffBnOI=";
 
   nativeBuildInputs = [
     pkg-config
@@ -36,6 +37,7 @@ rustPlatform.buildRustPackage {
     gdk-pixbuf
     glib
     gtk3
+    gtk-layer-shell
     cairo
     atk
     pango
