From: "Jorge Javier Araya Navarro" <jorge@esavara.cr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: shackra -> elzorrorebelde
Date: Sun, 09 Aug 2026 06:13:33 +0000
Message-ID: <550704.patch.b792f62e04fb@nixpkgs.nixlore.dev>
In-Reply-To: <550704@nixpkgs.nixlore.dev>
References: <550704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550704/commits/b792f62e04fbc11527958ff6a41165c17d6d111d
X-GitHub-Login: elzorrorebelde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the name of my GitHub account, also renamed any references
used.
---
 maintainers/maintainer-list.nix                      | 12 ++++++------
 .../video/obs-studio/plugins/obs-source-record.nix   |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8480a2f42314..5cb469152a08 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8233,6 +8233,12 @@
     githubId = 1365692;
     name = "Will Fancher";
   };
+  elzorrorebelde = {
+    name = "Jorge Javier Araya Navarro";
+    email = "jorge@esavara.cr";
+    github = "elzorrorebelde";
+    githubId = 1055216;
+  };
   emaiax = {
     email = "github@emaiax.dev";
     github = "emaiax";
@@ -25913,12 +25919,6 @@
     githubId = 5512096;
     name = "Sébastien Guimmara";
   };
-  shackra = {
-    name = "Jorge Javier Araya Navarro";
-    email = "jorge@esavara.cr";
-    github = "shackra";
-    githubId = 1055216;
-  };
   shadaj = {
     github = "shadaj";
     githubId = 543055;
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-source-record.nix b/pkgs/applications/video/obs-studio/plugins/obs-source-record.nix
index f4d4caa3ff46..8cc0e0fae8c5 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-source-record.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-source-record.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/exeldro/obs-source-record";
     maintainers = with lib.maintainers; [
       robbins
-      shackra
+      elzorrorebelde
     ];
     license = lib.licenses.gpl2Only;
     inherit (obs-studio.meta) platforms;
