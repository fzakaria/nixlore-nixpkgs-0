From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/93] python3Packages.tesla-fleet-api: 1.7.6 -> 1.12.1
Date: Wed, 02 Sep 2026 20:40:13 +0000
Message-ID: <559280.patch.93b16314fa2b@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/93b16314fa2b4730ed187b90b773136be6b9bc03
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Teslemetry/python-tesla-fleet-api/compare/v1.7.6...v1.12.1

Changelog: https://github.com/Teslemetry/python-tesla-fleet-api/releases/tag/v1.12.1
---
 pkgs/development/python-modules/tesla-fleet-api/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tesla-fleet-api/default.nix b/pkgs/development/python-modules/tesla-fleet-api/default.nix
index 3ccbabd0a39e..bc70cc5d0ba4 100644
--- a/pkgs/development/python-modules/tesla-fleet-api/default.nix
+++ b/pkgs/development/python-modules/tesla-fleet-api/default.nix
@@ -10,19 +10,20 @@
   fetchFromGitHub,
   protobuf,
   setuptools,
+  tesla-protocol,
   typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "tesla-fleet-api";
-  version = "1.7.6";
+  version = "1.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Teslemetry";
     repo = "python-tesla-fleet-api";
     tag = "v${version}";
-    hash = "sha256-EgHV0O2i6ib85D23qPCPkVN1RAOQ/PzNVwz8VQIF7xw=";
+    hash = "sha256-w/yEfAM2NRxg5yXXPxuudAY1qRSZDgRX+GirIgMi3gY=";
   };
 
   build-system = [ setuptools ];
@@ -35,6 +36,7 @@ buildPythonPackage rec {
     bleak-retry-connector
     cryptography
     protobuf
+    tesla-protocol
     typing-extensions
   ];
 
