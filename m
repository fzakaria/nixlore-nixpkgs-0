From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resolvematrix: 1.5.0 -> 1.6.0
Date: Mon, 30 Nov 2026 18:59:22 +0000
Message-ID: <595722.patch.60781fcb2ed9@nixpkgs.nixlore.dev>
In-Reply-To: <595722@nixpkgs.nixlore.dev>
References: <595722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595722/commits/60781fcb2ed995b9e8cdde5de4b8d79af73fcff7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4a7a7f5290c98e6bb5599f97bb7dfba992a8d575)
---
 pkgs/by-name/re/resolvematrix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/resolvematrix/package.nix b/pkgs/by-name/re/resolvematrix/package.nix
index d44c6692883a..5be07b734e54 100644
--- a/pkgs/by-name/re/resolvematrix/package.nix
+++ b/pkgs/by-name/re/resolvematrix/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "resolvematrix";
-  version = "1.5.0";
+  version = "1.6.0";
 
   __structuredAttrs = true;
 
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "continuwuation";
     repo = "resolvematrix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k5n7OQh+lQUMap9fvscpRxHLSQFzZ/7aRhqy7JSop7U=";
+    hash = "sha256-RKIM5xG29Qmvu1N9UyBA0gmOf5aHL/1k5mB4XrjW73E=";
   };
 
   buildAndTestSubdir = "cli";
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-H2IpJdYp/J/C9GmxPyPlijumjJ0qxONMwJUhKvszI6s=";
+    hash = "sha256-LrRK1cfxXb51OEk2R3zgVu/9+qPhsIM3VXQuXWKPPZk=";
   };
 
   meta = {
