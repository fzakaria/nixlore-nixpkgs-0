From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop kragniz
Date: Fri, 08 May 2026 20:23:20 +0000
Message-ID: <518177.patch.fa0a87454d8a@nixpkgs.nixlore.dev>
In-Reply-To: <518177@nixpkgs.nixlore.dev>
References: <518177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518177/commits/fa0a87454d8a9824a3d4f8e0c33e0368d2c265bb
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix                          | 6 ------
 pkgs/applications/misc/opencpn/default.nix               | 1 -
 pkgs/by-name/cm/cmocka/package.nix                       | 3 +--
 pkgs/by-name/he/hedgewars/package.nix                    | 1 -
 pkgs/by-name/op/openrw/package.nix                       | 2 +-
 pkgs/by-name/sa/sailsd/package.nix                       | 2 +-
 pkgs/development/python-modules/cookiecutter/default.nix | 2 +-
 7 files changed, 4 insertions(+), 13 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d8c6d8b91849..615e8d43925b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14670,12 +14670,6 @@
     githubId = 83026656;
     name = "kraftnix";
   };
-  kragniz = {
-    email = "louis@kragniz.eu";
-    github = "kragniz";
-    githubId = 735008;
-    name = "Louis Taylor";
-  };
   kranurag7 = {
     email = "contact.anurag7@gmail.com";
     github = "kranurag7";
diff --git a/pkgs/applications/misc/opencpn/default.nix b/pkgs/applications/misc/opencpn/default.nix
index 1ae9cdb2a8ec..fa82547e8302 100644
--- a/pkgs/applications/misc/opencpn/default.nix
+++ b/pkgs/applications/misc/opencpn/default.nix
@@ -155,7 +155,6 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Concise ChartPlotter/Navigator";
     maintainers = with lib.maintainers; [
-      kragniz
       lovesegfault
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/cm/cmocka/package.nix b/pkgs/by-name/cm/cmocka/package.nix
index 34cb30c206b1..8ba7d02ce785 100644
--- a/pkgs/by-name/cm/cmocka/package.nix
+++ b/pkgs/by-name/cm/cmocka/package.nix
@@ -56,8 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://cmocka.org/";
     license = lib.licenses.asl20;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      kragniz
+    maintainers = [
     ];
   };
 })
diff --git a/pkgs/by-name/he/hedgewars/package.nix b/pkgs/by-name/he/hedgewars/package.nix
index 8676d7bad743..9e8f8d3f861f 100644
--- a/pkgs/by-name/he/hedgewars/package.nix
+++ b/pkgs/by-name/he/hedgewars/package.nix
@@ -141,7 +141,6 @@ stdenv.mkDerivation (finalAttrs: {
       hedgehog or hedgehogs after a player's or CPU turn is shown only when
       all movement on the battlefield has ceased).'';
     maintainers = with lib.maintainers; [
-      kragniz
       fpletz
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/op/openrw/package.nix b/pkgs/by-name/op/openrw/package.nix
index 8efbb13b15ab..5118876c0a96 100644
--- a/pkgs/by-name/op/openrw/package.nix
+++ b/pkgs/by-name/op/openrw/package.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation {
       OpenRW is an open source re-implementation of Rockstar Games' Grand Theft
       Auto III, a classic 3D action game first published in 2001.
     '';
-    maintainers = with lib.maintainers; [ kragniz ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     mainProgram = "rwgame";
     badPlatforms = [
diff --git a/pkgs/by-name/sa/sailsd/package.nix b/pkgs/by-name/sa/sailsd/package.nix
index 8b677c624364..0d6994d70634 100644
--- a/pkgs/by-name/sa/sailsd/package.nix
+++ b/pkgs/by-name/sa/sailsd/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
       Sails is a simulator designed to test the AI of autonomous sailing
       robots. It emulates the basic physics of sailing a small single sail
       boat'';
-    maintainers = with lib.maintainers; [ kragniz ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     mainProgram = "sailsd";
   };
diff --git a/pkgs/development/python-modules/cookiecutter/default.nix b/pkgs/development/python-modules/cookiecutter/default.nix
index c89be0107a43..acc5525045a4 100644
--- a/pkgs/development/python-modules/cookiecutter/default.nix
+++ b/pkgs/development/python-modules/cookiecutter/default.nix
@@ -80,6 +80,6 @@ buildPythonPackage rec {
     description = "Command-line utility that creates projects from project templates";
     mainProgram = "cookiecutter";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ kragniz ];
+    maintainers = [ ];
   };
 }
