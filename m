From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] home-assistant: 2026.10.3 -> 2026.10.4
Date: Sat, 24 Oct 2026 22:38:21 +0000
Message-ID: <578549.patch.2071aa6c68fb@nixpkgs.nixlore.dev>
In-Reply-To: <578549@nixpkgs.nixlore.dev>
References: <578549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578549/commits/2071aa6c68fb515a726eaded0da700f244e5f8f7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant/core/compare/2026.10.3...2026.10.4

Changelog: https://github.com/home-assistant/core/releases/tag/2026.10.4
---
 pkgs/servers/home-assistant/component-packages.nix | 2 +-
 pkgs/servers/home-assistant/default.nix            | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 5b197e726d59..fb0dac5d7901 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2,7 +2,7 @@
 # Do not edit!
 
 {
-  version = "2026.10.3";
+  version = "2026.10.4";
   components = {
     "3_day_blinds" =
       ps: with ps; [
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 3c4422c4b937..77afb3539a51 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -152,7 +152,7 @@ let
   extraBuildInputs = extraPackages python3Packages;
 
   # Don't forget to run update-component-packages.py after updating
-  hassVersion = "2026.10.3";
+  hassVersion = "2026.10.4";
 
 in
 python3Packages.buildPythonApplication rec {
@@ -173,13 +173,13 @@ python3Packages.buildPythonApplication rec {
     owner = "home-assistant";
     repo = "core";
     tag = version;
-    hash = "sha256-VZeBOPp1K737SffYJkIhv9h8ZqmytD4XEs1uPSXk2A0=";
+    hash = "sha256-RMjpLX8zFslvCkR6jYeinBpbKKYdiC+gdff90S4Dz4w=";
   };
 
   # Secondary source is pypi sdist for translations
   sdist = fetchPypi {
     inherit pname version;
-    hash = "sha256-OP9uuqIuoBLEJ9OhNJqUTLOy59VzPAssZ7Dm7jpiJQ0=";
+    hash = "sha256-hBD+y0NKuUs/dyTNgFhAUPDO64VsFu5wICwkA31iI4o=";
   };
 
   build-system = with python3Packages; [
