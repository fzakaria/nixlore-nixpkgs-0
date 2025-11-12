From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyezvizapi: 1.0.4.2 -> 1.0.4.3
Date: Wed, 12 Nov 2025 05:36:36 +0000
Message-ID: <460851.patch.18c9083bcbed@nixpkgs.nixlore.dev>
In-Reply-To: <460851@nixpkgs.nixlore.dev>
References: <460851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460851/commits/18c9083bcbedeececaefbe477c5ad20ee550fdb3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/RenierM26/pyEzvizApi/compare/1.0.4.2...1.0.4.3

Changelog: https://github.com/RenierM26/pyEzvizApi/releases/tag/1.0.4.3
---
 pkgs/development/python-modules/pyezvizapi/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyezvizapi/default.nix b/pkgs/development/python-modules/pyezvizapi/default.nix
index ff720b3aeb2a..a3bbd534b800 100644
--- a/pkgs/development/python-modules/pyezvizapi/default.nix
+++ b/pkgs/development/python-modules/pyezvizapi/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  aiohttp,
   paho-mqtt,
   pandas,
   pycryptodome,
@@ -13,20 +12,19 @@
 
 buildPythonPackage rec {
   pname = "pyezvizapi";
-  version = "1.0.4.2";
+  version = "1.0.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "RenierM26";
     repo = "pyEzvizApi";
     tag = version;
-    hash = "sha256-WZtXxkdUB7Rp4I2Hn4nzMv9GGnPWyXqPZuJClK/5eaU=";
+    hash = "sha256-uvEDaA7UFIugh0PiNhMid+hV1vqVjuY5VtqB9zBQ/9Q=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
-    aiohttp
     paho-mqtt
     pandas
     pycryptodome
