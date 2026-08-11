From: "Jorge Javier Araya Navarro" <jorge@esavara.cr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: shackra -> elzorrorebelde
Date: Tue, 11 Aug 2026 13:59:25 +0000
Message-ID: <551502.patch.50a61ade1bb1@nixpkgs.nixlore.dev>
In-Reply-To: <551502@nixpkgs.nixlore.dev>
References: <551502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551502/commits/50a61ade1bb16c6076539e0bacbcdd8a392f54d2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the name of my GitHub account, also renamed any references
used.

(cherry picked from commit b792f62e04fbc11527958ff6a41165c17d6d111d)
---
 maintainers/maintainer-list.nix                      | 12 ++++++------
 .../video/obs-studio/plugins/obs-source-record.nix   |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 779b0001ec0c..f1f710a128b8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7981,6 +7981,12 @@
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
@@ -25129,12 +25135,6 @@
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
index 9bc5f5683011..748ed6154df8 100644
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
