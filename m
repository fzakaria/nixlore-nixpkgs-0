From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: drop ingenieroariel
Date: Tue, 06 Jan 2026 14:57:05 +0000
Message-ID: <477460.patch.a98843c6fdfc@nixpkgs.nixlore.dev>
In-Reply-To: <477460@nixpkgs.nixlore.dev>
References: <477460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477460/commits/a98843c6fdfcd4c73063b61dc11679aee2551187
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2023, doesn't respond to maintainer pings.
---
 maintainers/maintainer-list.nix                   | 6 ------
 pkgs/by-name/ap/apache-airflow/python-package.nix | 1 -
 pkgs/by-name/te/tegola/package.nix                | 1 -
 3 files changed, 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f32738caf6ee..e656a6687ed4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11277,12 +11277,6 @@
     name = "Silvan Mosberger";
     keys = [ { fingerprint = "6C2B 55D4 4E04 8266 6B7D  DA1A 422E 9EDA E015 7170"; } ];
   };
-  ingenieroariel = {
-    email = "ariel@nunez.co";
-    github = "ingenieroariel";
-    githubId = 54999;
-    name = "Ariel Nunez";
-  };
   insipx = {
     email = "github@andrewplaza.dev";
     github = "insipx";
diff --git a/pkgs/by-name/ap/apache-airflow/python-package.nix b/pkgs/by-name/ap/apache-airflow/python-package.nix
index f9800b0700ec..e315c6ed3c91 100644
--- a/pkgs/by-name/ap/apache-airflow/python-package.nix
+++ b/pkgs/by-name/ap/apache-airflow/python-package.nix
@@ -347,7 +347,6 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       gbpdt
-      ingenieroariel
       taranarmo
     ];
   };
diff --git a/pkgs/by-name/te/tegola/package.nix b/pkgs/by-name/te/tegola/package.nix
index 23f05d771b59..382be621df08 100644
--- a/pkgs/by-name/te/tegola/package.nix
+++ b/pkgs/by-name/te/tegola/package.nix
@@ -51,7 +51,6 @@ buildGoModule {
     homepage = "https://www.tegola.io/";
     description = "Mapbox Vector Tile server";
     mainProgram = "tegola";
-    maintainers = with lib.maintainers; [ ingenieroariel ];
     teams = [ lib.teams.geospatial ];
     license = lib.licenses.mit;
   };
