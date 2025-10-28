From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: retire pbogdan
Date: Tue, 28 Oct 2025 22:49:12 +0000
Message-ID: <456605.patch.71bda90ee942@nixpkgs.nixlore.dev>
In-Reply-To: <456605@nixpkgs.nixlore.dev>
References: <456605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456605/commits/71bda90ee9425ad74c7e3bf2a8784b6d8524317d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No active contributions since 2020.
---
 maintainers/maintainer-list.nix               | 6 ------
 pkgs/applications/audio/quodlibet/default.nix | 4 +---
 pkgs/by-name/gn/gnome-feeds/package.nix       | 1 -
 3 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e1872cc3e4b3..cfc9a9407c29 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20018,12 +20018,6 @@
     githubId = 6498458;
     name = "pebble kite";
   };
-  pbogdan = {
-    email = "ppbogdan@gmail.com";
-    github = "pbogdan";
-    githubId = 157610;
-    name = "Piotr Bogdan";
-  };
   pborzenkov = {
     email = "pavel@borzenkov.net";
     github = "pborzenkov";
diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
index 01159d75be44..d1740db71df6 100644
--- a/pkgs/applications/audio/quodlibet/default.nix
+++ b/pkgs/applications/audio/quodlibet/default.nix
@@ -193,8 +193,6 @@ python3.pkgs.buildPythonApplication rec {
     '';
     homepage = "https://quodlibet.readthedocs.io/en/latest";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      pbogdan
-    ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/gn/gnome-feeds/package.nix b/pkgs/by-name/gn/gnome-feeds/package.nix
index e502a17bdbed..7e4765a50dea 100644
--- a/pkgs/by-name/gn/gnome-feeds/package.nix
+++ b/pkgs/by-name/gn/gnome-feeds/package.nix
@@ -87,7 +87,6 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://gitlab.gnome.org/World/gfeeds";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
-      pbogdan
       aleksana
     ];
     platforms = lib.platforms.linux;
