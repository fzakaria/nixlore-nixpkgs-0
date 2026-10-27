From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flap-alerted: 4.5.0 -> 4.6.0
Date: Tue, 27 Oct 2026 14:44:21 +0000
Message-ID: <579680.patch.d9d7e8d1e83d@nixpkgs.nixlore.dev>
In-Reply-To: <579680@nixpkgs.nixlore.dev>
References: <579680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579680/commits/d9d7e8d1e83dc57ae24e9ce76b36980300ae5f51
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Kioubit/FlapAlerted/releases/tag/v4.6.0
Diff: https://github.com/Kioubit/FlapAlerted/compare/v4.5.0...v4.6.0
(cherry picked from commit d88d71efdc3325166618621c985ea2e6258b354d)
---
 pkgs/by-name/fl/flap-alerted/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/flap-alerted/package.nix b/pkgs/by-name/fl/flap-alerted/package.nix
index 8430e2cfb3e6..4ae66f925930 100644
--- a/pkgs/by-name/fl/flap-alerted/package.nix
+++ b/pkgs/by-name/fl/flap-alerted/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
@@ -16,16 +16,16 @@
   withRoaFilter ? false,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "flap-alerted";
-  version = "4.5.0";
+  version = "4.6.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Kioubit";
     repo = "FlapAlerted";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-D4+FLAMt/cHXCks4GQI33ymbZIHzBajpvKU6QQntofk=";
+    hash = "sha256-7uK8d0XLSYRWHmw7wMxJsNpefdJTdzWWc5/lavz1vjM=";
   };
 
   vendorHash = null;
