From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] identity: 25.03 -> 25.10.1
Date: Sat, 14 Mar 2026 19:47:16 +0000
Message-ID: <499900.patch.098713dbc3ef@nixpkgs.nixlore.dev>
In-Reply-To: <499900@nixpkgs.nixlore.dev>
References: <499900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499900/commits/098713dbc3ef4959580027d7cbbe4d47ae1ad4c9
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/identity/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/id/identity/package.nix b/pkgs/by-name/id/identity/package.nix
index 543c906f90ec..761d26f02dec 100644
--- a/pkgs/by-name/id/identity/package.nix
+++ b/pkgs/by-name/id/identity/package.nix
@@ -12,6 +12,7 @@
   gtk4,
   lcms,
   libadwaita,
+  libglycin-gtk4,
   libseccomp,
   libwebp,
   meson,
@@ -26,19 +27,19 @@
 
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
@@ -69,6 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk4
     lcms
     libadwaita
+    libglycin-gtk4
     libseccomp
     libwebp
   ];
