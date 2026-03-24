From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.python-google-weather-api: 0.0.4 -> 0.0.6
Date: Tue, 24 Mar 2026 19:40:49 +0000
Message-ID: <503130.patch.5bc635fdb793@nixpkgs.nixlore.dev>
In-Reply-To: <503130@nixpkgs.nixlore.dev>
References: <503130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503130/commits/5bc635fdb7937860d0ba549b518c40ec326ad8dd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tronikos/python-google-weather-api/compare/v0.0.4...v0.0.6

Changelog: https://github.com/tronikos/python-google-weather-api/releases/tag/v0.0.6
---
 .../python-modules/python-google-weather-api/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-google-weather-api/default.nix b/pkgs/development/python-modules/python-google-weather-api/default.nix
index 0eccbed7cb73..4b24304ef9e2 100644
--- a/pkgs/development/python-modules/python-google-weather-api/default.nix
+++ b/pkgs/development/python-modules/python-google-weather-api/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "python-google-weather-api";
-  version = "0.0.4";
+  version = "0.0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tronikos";
     repo = "python-google-weather-api";
     tag = "v${version}";
-    hash = "sha256-5ljKaIwG78oufb0iRaqTY46wxelAiuQUvhmRbZWo5Fk=";
+    hash = "sha256-Vbiw2fbSGBIBmM8siRSTSjt64ZM7k/HFv/V66dzY6B0=";
   };
 
   build-system = [ setuptools ];
