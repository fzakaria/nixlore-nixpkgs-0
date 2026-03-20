From: "Tiantian Li" <i@arcohol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] identity: 25.03 -> 25.10.1
Date: Fri, 20 Mar 2026 22:05:27 +0000
Message-ID: <501779.patch.3c34633a1fc9@nixpkgs.nixlore.dev>
In-Reply-To: <501779@nixpkgs.nixlore.dev>
References: <501779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501779/commits/3c34633a1fc9cf63062feec31b574729c3b90b5f
X-GitHub-Login: Arcohol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/identity/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/id/identity/package.nix b/pkgs/by-name/id/identity/package.nix
index 543c906f90ec..10c267b311ed 100644
--- a/pkgs/by-name/id/identity/package.nix
+++ b/pkgs/by-name/id/identity/package.nix
@@ -10,9 +10,9 @@
   glib,
   gst_all_1,
   gtk4,
-  lcms,
   libadwaita,
-  libseccomp,
+  libglycin,
+  libglycin-gtk4,
   libwebp,
   meson,
   ninja,
@@ -26,19 +26,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "identity";
-  version = "25.03";
+  version = "25.10.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "YaLTeR";
     repo = "identity";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JZyhT220ARZ2rX0CZYeFkHx8i9ops7TcfGje0NKebnU=";
+    hash = "sha256-ThccOze4BkqAprk1Yt+Ughts0DFbBwLDYd4iE8ZMwxo=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-RCSTxtHXkLsH8smGp2XzQeV9SSpLx5llrFg3cgIsWKY=";
+    hash = "sha256-Do+20wh9F8xE+fA9Sg+8uyRojOF7Ih4taL/pZszU6xc=";
   };
 
   strictDeps = true;
@@ -67,9 +67,9 @@ stdenv.mkDerivation (finalAttrs: {
     gst_all_1.gst-plugins-good
     gst_all_1.gstreamer
     gtk4
-    lcms
     libadwaita
-    libseccomp
+    libglycin
+    libglycin-gtk4
     libwebp
   ];
 
