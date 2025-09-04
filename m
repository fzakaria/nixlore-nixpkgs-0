From: "Michael Smith" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop michaelshmitty
Date: Thu, 04 Sep 2025 12:26:30 +0000
Message-ID: <440140.patch.40c80ed80c8c@nixpkgs.nixlore.dev>
In-Reply-To: <440140@nixpkgs.nixlore.dev>
References: <440140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440140/commits/40c80ed80c8c4eefccf414238e87422ae7e1f454
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                        | 6 ------
 nixos/modules/services/web-apps/anuko-time-tracker.nix | 2 +-
 nixos/tests/anuko-time-tracker.nix                     | 2 +-
 pkgs/by-name/am/amiberry/package.nix                   | 2 +-
 pkgs/by-name/an/anuko-time-tracker/package.nix         | 2 +-
 5 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 18954cc4828b..116bd6799bda 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16644,12 +16644,6 @@
     githubId = 1699466;
     name = "Michael Peyton Jones";
   };
-  michaelshmitty = {
-    name = "Michael Smith";
-    email = "shmitty@protonmail.com";
-    github = "michaelshmitty";
-    githubId = 114845;
-  };
   michaelvanstraten = {
     name = "Michael van Straten";
     email = "michael@vanstraten.de";
diff --git a/nixos/modules/services/web-apps/anuko-time-tracker.nix b/nixos/modules/services/web-apps/anuko-time-tracker.nix
index f626cb8cb489..52cbfd5ae4f0 100644
--- a/nixos/modules/services/web-apps/anuko-time-tracker.nix
+++ b/nixos/modules/services/web-apps/anuko-time-tracker.nix
@@ -399,5 +399,5 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ michaelshmitty ];
+  meta.maintainers = with lib.maintainers; [ ];
 }
diff --git a/nixos/tests/anuko-time-tracker.nix b/nixos/tests/anuko-time-tracker.nix
index d65194664165..531847890761 100644
--- a/nixos/tests/anuko-time-tracker.nix
+++ b/nixos/tests/anuko-time-tracker.nix
@@ -2,7 +2,7 @@
 {
   name = "anuko-time-tracker";
   meta = {
-    maintainers = with pkgs.lib.maintainers; [ michaelshmitty ];
+    maintainers = with pkgs.lib.maintainers; [ ];
   };
   nodes = {
     machine = {
diff --git a/pkgs/by-name/am/amiberry/package.nix b/pkgs/by-name/am/amiberry/package.nix
index bfbf88632bcf..d712da77879d 100644
--- a/pkgs/by-name/am/amiberry/package.nix
+++ b/pkgs/by-name/am/amiberry/package.nix
@@ -103,7 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Optimized Amiga emulator for Linux/macOS";
     license = licenses.gpl3;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ michaelshmitty ];
+    maintainers = with maintainers; [ ];
     mainProgram = "amiberry";
   };
 })
diff --git a/pkgs/by-name/an/anuko-time-tracker/package.nix b/pkgs/by-name/an/anuko-time-tracker/package.nix
index ddbc129c3a6b..43170c55116f 100644
--- a/pkgs/by-name/an/anuko-time-tracker/package.nix
+++ b/pkgs/by-name/an/anuko-time-tracker/package.nix
@@ -38,6 +38,6 @@ stdenvNoCC.mkDerivation {
     license = lib.licenses.sspl;
     homepage = "https://github.com/anuko/timetracker/";
     platforms = php.meta.platforms;
-    maintainers = with lib.maintainers; [ michaelshmitty ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
