From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop penguwin
Date: Sat, 08 Nov 2025 16:52:29 +0000
Message-ID: <459806.patch.3f43c3223440@nixpkgs.nixlore.dev>
In-Reply-To: <459806@nixpkgs.nixlore.dev>
References: <459806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459806/commits/3f43c32234404c36423c029bc841728c3130581f
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2023.
---
 maintainers/maintainer-list.nix         | 6 ------
 pkgs/by-name/ch/charm/package.nix       | 2 +-
 pkgs/by-name/du/duf/package.nix         | 5 +----
 pkgs/by-name/gl/glow/package.nix        | 5 +----
 pkgs/by-name/im/img-cat/package.nix     | 2 +-
 pkgs/by-name/me/melt/package.nix        | 2 +-
 pkgs/by-name/ne/nextinspace/package.nix | 2 +-
 pkgs/by-name/sk/skate/package.nix       | 4 +---
 pkgs/by-name/sl/slides/package.nix      | 5 +----
 pkgs/by-name/so/soft-serve/package.nix  | 2 +-
 pkgs/by-name/vh/vhs/package.nix         | 5 +----
 pkgs/by-name/wi/wishlist/package.nix    | 5 +----
 12 files changed, 11 insertions(+), 34 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 535ef1d43934..930cd5adf3ba 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20158,12 +20158,6 @@
     githubId = 121009904;
     name = "penalty1083";
   };
-  penguwin = {
-    email = "penguwin@penguwin.eu";
-    github = "penguwin";
-    githubId = 13225611;
-    name = "Nicolas Martin";
-  };
   pentane = {
     email = "cyclopentane@aidoskyneen.eu";
     github = "cyclic-pentane";
diff --git a/pkgs/by-name/ch/charm/package.nix b/pkgs/by-name/ch/charm/package.nix
index 0f787108760b..883bb129ddf9 100644
--- a/pkgs/by-name/ch/charm/package.nix
+++ b/pkgs/by-name/ch/charm/package.nix
@@ -28,7 +28,7 @@ buildGoModule rec {
     homepage = "https://github.com/charmbracelet/charm";
     changelog = "https://github.com/charmbracelet/charm/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ penguwin ];
+    maintainers = [ ];
     mainProgram = "charm";
   };
 }
diff --git a/pkgs/by-name/du/duf/package.nix b/pkgs/by-name/du/duf/package.nix
index 2841a39c95da..2b46f45913dc 100644
--- a/pkgs/by-name/du/duf/package.nix
+++ b/pkgs/by-name/du/duf/package.nix
@@ -34,10 +34,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/muesli/duf/";
     description = "Disk Usage/Free Utility";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      penguwin
-      sigmasquadron
-    ];
+    maintainers = with lib.maintainers; [ sigmasquadron ];
     mainProgram = "duf";
   };
 })
diff --git a/pkgs/by-name/gl/glow/package.nix b/pkgs/by-name/gl/glow/package.nix
index 76c026ec6fe1..f18173ed1769 100644
--- a/pkgs/by-name/gl/glow/package.nix
+++ b/pkgs/by-name/gl/glow/package.nix
@@ -41,10 +41,7 @@ buildGoModule rec {
     homepage = "https://github.com/charmbracelet/glow";
     changelog = "https://github.com/charmbracelet/glow/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      Br1ght0ne
-      penguwin
-    ];
+    maintainers = with lib.maintainers; [ Br1ght0ne ];
     mainProgram = "glow";
   };
 }
diff --git a/pkgs/by-name/im/img-cat/package.nix b/pkgs/by-name/im/img-cat/package.nix
index ef8493e75740..597a194217db 100644
--- a/pkgs/by-name/im/img-cat/package.nix
+++ b/pkgs/by-name/im/img-cat/package.nix
@@ -21,7 +21,7 @@ buildGoModule rec {
     description = "Tool to output images as RGB ANSI graphics on the terminal";
     homepage = "https://github.com/trashhalo/imgcat";
     license = licenses.mit;
-    maintainers = with maintainers; [ penguwin ];
+    maintainers = [ ];
     mainProgram = "imgcat";
   };
 }
diff --git a/pkgs/by-name/me/melt/package.nix b/pkgs/by-name/me/melt/package.nix
index 1b59bd84a078..ae3f1b911fa1 100644
--- a/pkgs/by-name/me/melt/package.nix
+++ b/pkgs/by-name/me/melt/package.nix
@@ -29,6 +29,6 @@ buildGoModule rec {
     homepage = "https://github.com/charmbracelet/melt";
     changelog = "https://github.com/charmbracelet/melt/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ penguwin ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ne/nextinspace/package.nix b/pkgs/by-name/ne/nextinspace/package.nix
index 6f0a5fcac2a7..3b8c5b2a11e6 100644
--- a/pkgs/by-name/ne/nextinspace/package.nix
+++ b/pkgs/by-name/ne/nextinspace/package.nix
@@ -41,6 +41,6 @@ python3.pkgs.buildPythonApplication rec {
     mainProgram = "nextinspace";
     homepage = "https://github.com/The-Kid-Gid/nextinspace";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ penguwin ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/sk/skate/package.nix b/pkgs/by-name/sk/skate/package.nix
index d9b7dddfebef..22c5e980390d 100644
--- a/pkgs/by-name/sk/skate/package.nix
+++ b/pkgs/by-name/sk/skate/package.nix
@@ -29,9 +29,7 @@ buildGoModule rec {
     homepage = "https://github.com/charmbracelet/skate";
     changelog = "https://github.com/charmbracelet/skate/releases/tag/${src.rev}";
     license = licenses.mit;
-    maintainers = with maintainers; [
-      penguwin
-    ];
+    maintainers = [ ];
     mainProgram = "skate";
   };
 }
diff --git a/pkgs/by-name/sl/slides/package.nix b/pkgs/by-name/sl/slides/package.nix
index 6dff3aba591f..c38e05b10e46 100644
--- a/pkgs/by-name/sl/slides/package.nix
+++ b/pkgs/by-name/sl/slides/package.nix
@@ -35,10 +35,7 @@ buildGoModule rec {
     homepage = "https://github.com/maaslalani/slides";
     changelog = "https://github.com/maaslalani/slides/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      maaslalani
-      penguwin
-    ];
+    maintainers = with lib.maintainers; [ maaslalani ];
     mainProgram = "slides";
   };
 }
diff --git a/pkgs/by-name/so/soft-serve/package.nix b/pkgs/by-name/so/soft-serve/package.nix
index da94b27f8806..4afa6f812109 100644
--- a/pkgs/by-name/so/soft-serve/package.nix
+++ b/pkgs/by-name/so/soft-serve/package.nix
@@ -51,6 +51,6 @@ buildGoModule rec {
     changelog = "https://github.com/charmbracelet/soft-serve/releases/tag/v${version}";
     mainProgram = "soft";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ penguwin ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/vh/vhs/package.nix b/pkgs/by-name/vh/vhs/package.nix
index ecf7267f1091..518f31d2d782 100644
--- a/pkgs/by-name/vh/vhs/package.nix
+++ b/pkgs/by-name/vh/vhs/package.nix
@@ -60,9 +60,6 @@ buildGoModule rec {
     homepage = "https://github.com/charmbracelet/vhs";
     changelog = "https://github.com/charmbracelet/vhs/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      maaslalani
-      penguwin
-    ];
+    maintainers = with lib.maintainers; [ maaslalani ];
   };
 }
diff --git a/pkgs/by-name/wi/wishlist/package.nix b/pkgs/by-name/wi/wishlist/package.nix
index 3acb036d058d..152690f60984 100644
--- a/pkgs/by-name/wi/wishlist/package.nix
+++ b/pkgs/by-name/wi/wishlist/package.nix
@@ -30,10 +30,7 @@ buildGoModule rec {
     homepage = "https://github.com/charmbracelet/wishlist";
     changelog = "https://github.com/charmbracelet/wishlist/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      caarlos0
-      penguwin
-    ];
+    maintainers = with lib.maintainers; [ caarlos0 ];
     mainProgram = "wishlist";
   };
 }
