From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.garminconnect: remove unnecessary withings-sync dependency
Date: Thu, 21 May 2026 10:45:16 +0000
Message-ID: <522615.patch.42edbe3108ec@nixpkgs.nixlore.dev>
In-Reply-To: <522615@nixpkgs.nixlore.dev>
References: <522615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522615/commits/42edbe3108ecceea70098b98afb7fa7dd9439d14
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/garminconnect/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/garminconnect/default.nix b/pkgs/development/python-modules/garminconnect/default.nix
index a26fd39a3337..3c6d352af9c2 100644
--- a/pkgs/development/python-modules/garminconnect/default.nix
+++ b/pkgs/development/python-modules/garminconnect/default.nix
@@ -5,7 +5,6 @@
   garth,
   pdm-backend,
   requests,
-  withings-sync,
 }:
 
 buildPythonPackage rec {
@@ -22,7 +21,6 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "garth"
-    "withings-sync"
   ];
 
   build-system = [ pdm-backend ];
@@ -30,7 +28,6 @@ buildPythonPackage rec {
   dependencies = [
     garth
     requests
-    withings-sync
   ];
 
   # Tests require a token
