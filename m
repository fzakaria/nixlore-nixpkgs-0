From: "Silver" <hadichokr@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: rename silverhadch to silver-zxy
Date: Thu, 05 Nov 2026 14:33:14 +0000
Message-ID: <583636.patch.408182bd7fe1@nixpkgs.nixlore.dev>
In-Reply-To: <583636@nixpkgs.nixlore.dev>
References: <583636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583636/commits/408182bd7fe15c73c12b8a96465bace5c7815314
X-GitHub-Login: silver-zxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrates my Nixpkgs maintainer handle from silverhadch to silver-zxy.
---
 maintainers/maintainer-list.nix   | 8 ++++----
 pkgs/by-name/my/myman/package.nix | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3cb094fad792..d8b4882fd31c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27302,12 +27302,12 @@
     github = "Silver-Golden";
     githubId = 7858375;
   };
-  silverhadch = {
+  silver-zxy = {
     email = "hadichokr@icloud.com";
-    matrix = "@silverhadch07:matrix.org";
+    matrix = "@sillygober:matrix.org";
     name = "Hadi Chokr";
-    github = "silverhadch";
-    githubId = 158838697;
+    github = "silver-zxy";
+    githubId = 352581001;
   };
   simarra = {
     name = "simarra";
diff --git a/pkgs/by-name/my/myman/package.nix b/pkgs/by-name/my/myman/package.nix
index 5baa056e6cd4..fee2e7f952f2 100644
--- a/pkgs/by-name/my/myman/package.nix
+++ b/pkgs/by-name/my/myman/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Text-mode videogame inspired by Namco's Pac-Man";
     homepage = "https://myman.sourceforge.io/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ silverhadch ];
+    maintainers = with lib.maintainers; [ silver-zxy ];
     platforms = lib.platforms.unix;
     mainProgram = "myman";
   };
