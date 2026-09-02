From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/93] python3Packages.victron-mqtt: 2026.8.0 -> 2026.8.9
Date: Wed, 02 Sep 2026 20:40:15 +0000
Message-ID: <559280.patch.04bc8f68fc9c@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/04bc8f68fc9c8140527fbac13615f6b68b50e84e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tomer-w/victron_mqtt/compare/v2026.8.0...v2026.8.9

Changelog: https://github.com/tomer-w/victron_mqtt/releases/tag/v2026.8.9
---
 pkgs/development/python-modules/victron-mqtt/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/victron-mqtt/default.nix b/pkgs/development/python-modules/victron-mqtt/default.nix
index 4c6c99492b92..ab3b48934a6f 100644
--- a/pkgs/development/python-modules/victron-mqtt/default.nix
+++ b/pkgs/development/python-modules/victron-mqtt/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
@@ -13,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "victron-mqtt";
-  version = "2026.8.0";
+  version = "2026.8.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tomer-w";
     repo = "victron_mqtt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5bY5IG+WgCwgAv4i/RidiRmEzO0iuhTBKRl63nMdnAo=";
+    hash = "sha256-dO8uGjC5RRANNbAL0i3yPLP04rrTK/7rz0UX3/5ClbQ=";
   };
 
   build-system = [
@@ -32,6 +33,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
+    aiohttp
     paho-mqtt
   ];
 
