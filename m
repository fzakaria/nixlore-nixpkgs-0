From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meteo-lt-pkg: 0.4.0 -> 0.7.1
Date: Sat, 28 Feb 2026 04:35:54 +0000
Message-ID: <495087.patch.6859e1b6ed91@nixpkgs.nixlore.dev>
In-Reply-To: <495087@nixpkgs.nixlore.dev>
References: <495087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495087/commits/6859e1b6ed9112da9db46c1871ce24f142b1c961
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Brunas/meteo_lt-pkg/compare/v0.4.0...v0.7.1

Changelog: https://github.com/Brunas/meteo_lt-pkg/blob/v0.7.1/CHANGELOG.md
---
 pkgs/development/python-modules/meteo-lt-pkg/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/meteo-lt-pkg/default.nix b/pkgs/development/python-modules/meteo-lt-pkg/default.nix
index 6b556f7a5e82..d8c2bfc1d7e1 100644
--- a/pkgs/development/python-modules/meteo-lt-pkg/default.nix
+++ b/pkgs/development/python-modules/meteo-lt-pkg/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "meteo-lt-pkg";
-  version = "0.4.0";
+  version = "0.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Brunas";
     repo = "meteo_lt-pkg";
     tag = "v${version}";
-    hash = "sha256-JYuWO9w0JHjmx4pnjh/WSKJNxVePkqWzPew0wd06uJ8=";
+    hash = "sha256-qAgXyo7vpehGkOK2NJWX70YPEyO7kdVhQalm/p+jPRU=";
   };
 
   build-system = [ setuptools ];
@@ -35,6 +35,7 @@ buildPythonPackage rec {
 
   disabledTests = [
     # tests contact api.meteo.lt
+    "test_context_manager"
     "test_get_forecast"
     "test_get_nearest_place"
   ];
