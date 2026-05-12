From: "Noah Biewesch" <dev@noahbiewesch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] maintainers: rename naho to noahbiewesch
Date: Tue, 12 May 2026 21:55:30 +0000
Message-ID: <519557.patch.c3ecc39c7c41@nixpkgs.nixlore.dev>
In-Reply-To: <519557@nixpkgs.nixlore.dev>
References: <519557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519557/commits/c3ecc39c7c4114b423fff5a6f67b7d6af82d96bd
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                   | 14 +++++++-------
 pkgs/by-name/an/antora-lunr-extension/package.nix |  2 +-
 pkgs/by-name/an/antora-ui-default/package.nix     |  6 +++---
 pkgs/by-name/an/antora/package.nix                |  2 +-
 pkgs/by-name/an/antora/test/default.nix           |  2 +-
 pkgs/by-name/mp/mpv/scripts/twitch-chat.nix       |  2 +-
 6 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ccee1a4e1745..34aa20b3aa5a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19044,13 +19044,6 @@
     github = "nagymathev";
     githubId = 49335802;
   };
-  naho = {
-    github = "trueNAHO";
-    githubId = 90870942;
-    name = "Noah Biewesch";
-    email = "nix@noahbiewesch.com";
-    keys = [ { fingerprint = "5FC6 088A FB1A 609D 4532  F919 0C1C 177B 3B64 68E0"; } ];
-  };
   nalbyuites = {
     email = "ashijit007@gmail.com";
     github = "nalbyuites";
@@ -19865,6 +19858,13 @@
     github = "Noah765";
     githubId = 99338019;
   };
+  noahbiewesch = {
+    github = "trueNAHO";
+    githubId = 90870942;
+    name = "Noah Biewesch";
+    email = "nix@noahbiewesch.com";
+    keys = [ { fingerprint = "5FC6 088A FB1A 609D 4532  F919 0C1C 177B 3B64 68E0"; } ];
+  };
   noahfraiture = {
     name = "Noahcode";
     email = "pro@noahcode.dev";
diff --git a/pkgs/by-name/an/antora-lunr-extension/package.nix b/pkgs/by-name/an/antora-lunr-extension/package.nix
index b0ed88129957..b16f954dc738 100644
--- a/pkgs/by-name/an/antora-lunr-extension/package.nix
+++ b/pkgs/by-name/an/antora-lunr-extension/package.nix
@@ -57,7 +57,7 @@ buildNpmPackage rec {
       key](https://docs.antora.org/antora/3.1/extend/enable-extension).
     '';
 
-    maintainers = [ lib.maintainers.naho ];
+    maintainers = [ lib.maintainers.noahbiewesch ];
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/an/antora-ui-default/package.nix b/pkgs/by-name/an/antora-ui-default/package.nix
index 081758d8493f..e910de74e813 100644
--- a/pkgs/by-name/an/antora-ui-default/package.nix
+++ b/pkgs/by-name/an/antora-ui-default/package.nix
@@ -15,8 +15,8 @@ stdenvNoCC.mkDerivation {
   pname = "antora-ui-default";
   version = "0-unstable-2024-12-26";
 
-  # The UI bundle is fetched from lib.maintainers.naho's antora-ui-default fork
-  # for the following reasons:
+  # The UI bundle is fetched from lib.maintainers.noahbiewesch's
+  # antora-ui-default fork for the following reasons:
   #
   # > The UI bundle is currently unpackaged [1] [2], and only accessible by
   # > fetching the latest GitLab artifact or building from source. Neither
@@ -71,7 +71,7 @@ stdenvNoCC.mkDerivation {
       references.
     '';
 
-    maintainers = [ lib.maintainers.naho ];
+    maintainers = [ lib.maintainers.noahbiewesch ];
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/an/antora/package.nix b/pkgs/by-name/an/antora/package.nix
index 41efaaabff61..176befb9f513 100644
--- a/pkgs/by-name/an/antora/package.nix
+++ b/pkgs/by-name/an/antora/package.nix
@@ -46,7 +46,7 @@ buildNpmPackage rec {
 
     maintainers = with lib.maintainers; [
       ehllie
-      naho
+      noahbiewesch
     ];
 
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/an/antora/test/default.nix b/pkgs/by-name/an/antora/test/default.nix
index b473a87b1434..f8f552d9face 100644
--- a/pkgs/by-name/an/antora/test/default.nix
+++ b/pkgs/by-name/an/antora/test/default.nix
@@ -60,7 +60,7 @@ stdenvNoCC.mkDerivation {
   meta = {
     description = "Reproducible Antora test framework";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.naho ];
+    maintainers = [ lib.maintainers.noahbiewesch ];
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/mp/mpv/scripts/twitch-chat.nix b/pkgs/by-name/mp/mpv/scripts/twitch-chat.nix
index dc8f8f71091f..42358a60e6e4 100644
--- a/pkgs/by-name/mp/mpv/scripts/twitch-chat.nix
+++ b/pkgs/by-name/mp/mpv/scripts/twitch-chat.nix
@@ -30,6 +30,6 @@ buildLua {
     description = "Show Twitch chat messages as subtitles when watching Twitch VOD with mpv";
     homepage = "https://github.com/CrendKing/mpv-twitch-chat";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.naho ];
+    maintainers = [ lib.maintainers.noahbiewesch ];
   };
 }
