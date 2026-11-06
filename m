From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] python3Packages.tmodbus: 0.6.2 -> 1.1.0
Date: Fri, 06 Nov 2026 01:24:54 +0000
Message-ID: <583840.patch.72077b1a7412@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/72077b1a7412e57e53e748ce1012197e593f244e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wlcrs/tmodbus/compare/v0.6.2...v1.1.0

Changelog: https://github.com/wlcrs/tmodbus/releases/tag/v1.1.0
---
 pkgs/development/python-modules/tmodbus/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tmodbus/default.nix b/pkgs/development/python-modules/tmodbus/default.nix
index af374b7a8148..1de1f9767d15 100644
--- a/pkgs/development/python-modules/tmodbus/default.nix
+++ b/pkgs/development/python-modules/tmodbus/default.nix
@@ -15,13 +15,13 @@
 }:
 
 let
-  version = "0.6.2";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "wlcrs";
     repo = "tmodbus";
     tag = "v${version}";
-    hash = "sha256-VqIke5S7x5Qm9dsk7/e8jqNYA1PQ7akdJVbXt0lcIC8=";
+    hash = "sha256-2UzEd6pyq77vEn/HRMX+SlCATVUGcrZu0aijZOY86mQ=";
   };
 
   rmodbus-server = rustPlatform.buildRustPackage (finalAttrs: {
@@ -32,7 +32,7 @@ let
 
     sourceRoot = "${src.name}/integration_tests/rmodbus";
 
-    cargoHash = "sha256-wJ6HVtl7X+1M3By06q02K2naBFEvZNWh42StOhJbYt0=";
+    cargoHash = "sha256-vZgLhVsdH8M42YyuJO0mBq/a1oAGmlqic3S72QcVjyA=";
 
     meta = {
       description = "Rust Modbus server";
