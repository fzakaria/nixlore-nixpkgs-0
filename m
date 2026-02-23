From: "asteriau" <dorahaladita@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] paradise-gtk: fix formatting
Date: Mon, 23 Feb 2026 09:17:28 +0000
Message-ID: <493252.patch.7409dd0ef911@nixpkgs.nixlore.dev>
In-Reply-To: <493252@nixpkgs.nixlore.dev>
References: <493252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493252/commits/7409dd0ef91120262fca71db38ea751b9273f962
X-GitHub-Login: asteriau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          | 12 ++++++------
 pkgs/by-name/pa/paradise-gtk/package.nix |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 93eba8b9e5d8..e6af1e39b5cc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -343,12 +343,6 @@
     githubId = 65275785;
     name = "Alexander Kenji Berthold";
   };
-  asteriau = {
-    email = "dorahaladita@gmail.com";
-    github = "asteriau";
-    githubId = 131019152;
-    name = "Laura";
-  };
   A1ca7raz = {
     email = "aya@wtm.moe";
     github = "A1ca7raz";
@@ -2470,6 +2464,12 @@
     githubId = 7745457;
     name = "Astavie";
   };
+  asteriau = {
+    email = "dorahaladita@gmail.com";
+    github = "asteriau";
+    githubId = 131019152;
+    name = "Laura";
+  };
   asterismono = {
     email = "cmiki@amono.me";
     github = "AsterisMono";
diff --git a/pkgs/by-name/pa/paradise-gtk/package.nix b/pkgs/by-name/pa/paradise-gtk/package.nix
index 1ceab1a826cb..e8ffef730761 100644
--- a/pkgs/by-name/pa/paradise-gtk/package.nix
+++ b/pkgs/by-name/pa/paradise-gtk/package.nix
@@ -4,7 +4,7 @@
   buildNpmPackage,
 }:
 
-buildNpmPackage rec {
+buildNpmPackage {
   pname = "paradise-gtk";
   version = "0-unstable-2022-06-13"; # No release, use commit's date
 
