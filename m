From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.blastdns: 2.0.3 -> 2.0.4
Date: Wed, 11 Nov 2026 07:40:21 +0000
Message-ID: <586593.patch.76d25128e6cb@nixpkgs.nixlore.dev>
In-Reply-To: <586593@nixpkgs.nixlore.dev>
References: <586593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586593/commits/76d25128e6cb1b0cddbb48d62898ff6ccb05f567
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blastdns/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/blastdns/default.nix b/pkgs/development/python-modules/blastdns/default.nix
index 6a21c5c81fa0..6cdc09954719 100644
--- a/pkgs/development/python-modules/blastdns/default.nix
+++ b/pkgs/development/python-modules/blastdns/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "blastdns";
-  version = "2.0.3";
+  version = "2.0.4";
   pyproject = true;
 
   __darwinAllowLocalNetworking = true;
@@ -25,12 +25,12 @@ buildPythonPackage (finalAttrs: {
     owner = "blacklanternsecurity";
     repo = "blastdns";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lfEAnTR4SrVHY/XGW1MLkaMUT4aXd2kt0iOkwbAyYLQ=";
+    hash = "sha256-Zw1iHuQD2jPifrp16eWXE1WJ8PuYW1P+wS6hkODI1pY=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-QGp4EqOEXSMSeE0ZT85SzpIGrhva//MXKEjZEd7oYgY=";
+    hash = "sha256-Q2OZhiLi/UcTjHyxPWeI+rJTv9zPKh3X8G030rfgDVY=";
   };
 
   build-system = [
