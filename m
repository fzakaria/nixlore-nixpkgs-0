From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] viceroy: 0.21.0 -> 0.21.1
Date: Thu, 17 Sep 2026 22:00:20 +0000
Message-ID: <564356.patch.23cf1129c0a7@nixpkgs.nixlore.dev>
In-Reply-To: <564356@nixpkgs.nixlore.dev>
References: <564356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564356/commits/23cf1129c0a75475d250dadd1ae8883ed362c8be
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fastly/viceroy/compare/v0.21.0...v0.21.1
---
 pkgs/by-name/vi/viceroy/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vi/viceroy/package.nix b/pkgs/by-name/vi/viceroy/package.nix
index c00cf6cfb0ed..3737274191d5 100644
--- a/pkgs/by-name/vi/viceroy/package.nix
+++ b/pkgs/by-name/vi/viceroy/package.nix
@@ -1,21 +1,23 @@
 {
+  lib,
   rustPlatform,
   fetchFromGitHub,
-  lib,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "viceroy";
-  version = "0.21.0";
+  version = "0.21.1";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "fastly";
     repo = "viceroy";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-7tX6wDGFsCkOPDIzM7fpZzUI2O6aLc6mM/5QIbNo0Tg=";
+    hash = "sha256-vwoJ7PixrO68vUSo+u10wFdeD0TU2cISNWcNJ4qLTB8=";
   };
 
-  cargoHash = "sha256-kRk0mv89AG7pMxFR6OvVAq0pbOw5czq/PdD2KP6KJmw=";
+  cargoHash = "sha256-dkoKFEeM6DI6Iaypgexa18YjoLySnIX1YfUItySx1Q0=";
 
   cargoTestFlags = [
     "--package"
