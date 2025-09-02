From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Adopt all geoarrow packages by the geospatial team
Date: Tue, 02 Sep 2025 13:10:14 +0000
Message-ID: <439551.patch.b21d1ea3b8c9@nixpkgs.nixlore.dev>
In-Reply-To: <439551@nixpkgs.nixlore.dev>
References: <439551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439551/commits/b21d1ea3b8c9e440c2daf9d17df1c020a454510c
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geoarrow-c/default.nix       | 1 +
 pkgs/development/python-modules/geoarrow-pandas/default.nix  | 1 +
 pkgs/development/python-modules/geoarrow-pyarrow/default.nix | 1 +
 3 files changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/geoarrow-c/default.nix b/pkgs/development/python-modules/geoarrow-c/default.nix
index d7b0eb34909b..c6832a88715a 100644
--- a/pkgs/development/python-modules/geoarrow-c/default.nix
+++ b/pkgs/development/python-modules/geoarrow-c/default.nix
@@ -49,5 +49,6 @@ buildPythonPackage rec {
     maintainers = with maintainers; [
       cpcloud
     ];
+    teams = [ lib.teams.geospatial ];
   };
 }
diff --git a/pkgs/development/python-modules/geoarrow-pandas/default.nix b/pkgs/development/python-modules/geoarrow-pandas/default.nix
index 5a68d34cc8dd..3ade7c417748 100644
--- a/pkgs/development/python-modules/geoarrow-pandas/default.nix
+++ b/pkgs/development/python-modules/geoarrow-pandas/default.nix
@@ -48,5 +48,6 @@ buildPythonPackage rec {
     maintainers = with maintainers; [
       cpcloud
     ];
+    teams = [ lib.teams.geospatial ];
   };
 }
diff --git a/pkgs/development/python-modules/geoarrow-pyarrow/default.nix b/pkgs/development/python-modules/geoarrow-pyarrow/default.nix
index c06a2f649057..371c6b2614e1 100644
--- a/pkgs/development/python-modules/geoarrow-pyarrow/default.nix
+++ b/pkgs/development/python-modules/geoarrow-pyarrow/default.nix
@@ -73,5 +73,6 @@ buildPythonPackage rec {
     maintainers = with maintainers; [
       cpcloud
     ];
+    teams = [ lib.teams.geospatial ];
   };
 }
