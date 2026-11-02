From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pycrdt-websocket: 0.16.5 -> 0.16.6
Date: Mon, 02 Nov 2026 23:15:31 +0000
Message-ID: <582459.patch.1c90ddb2ffb2@nixpkgs.nixlore.dev>
In-Reply-To: <582459@nixpkgs.nixlore.dev>
References: <582459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582459/commits/1c90ddb2ffb2f334a5a338a15d973afdcc152b61
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/y-crdt/pycrdt-websocket/compare/0.16.5...0.16.6

Changelog: https://github.com/jupyter-server/pycrdt-websocket/blob/0.16.6/CHANGELOG.md
---
 .../development/python-modules/pycrdt-websocket/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pycrdt-websocket/default.nix b/pkgs/development/python-modules/pycrdt-websocket/default.nix
index a354eb382802..12ad6d5b9a3f 100644
--- a/pkgs/development/python-modules/pycrdt-websocket/default.nix
+++ b/pkgs/development/python-modules/pycrdt-websocket/default.nix
@@ -10,7 +10,6 @@
   anyio,
   pycrdt,
   pycrdt-store,
-  sqlite-anyio,
 
   # optional-dependencies
   channels,
@@ -27,7 +26,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pycrdt-websocket";
-  version = "0.16.5";
+  version = "0.16.6";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -35,7 +34,7 @@ buildPythonPackage (finalAttrs: {
     owner = "y-crdt";
     repo = "pycrdt-websocket";
     tag = finalAttrs.version;
-    hash = "sha256-8Lsfyd6+XuVTFFy6DZd8MKvlIvwEwAeF+wC56v7Jx4U=";
+    hash = "sha256-k+0MuUhnKbzig8MrZmxHgTSuT3R4uh4DY+2CPmzf3bk=";
   };
 
   build-system = [ hatchling ];
@@ -44,7 +43,6 @@ buildPythonPackage (finalAttrs: {
     anyio
     pycrdt
     pycrdt-store
-    sqlite-anyio
   ];
 
   optional-dependencies = {
