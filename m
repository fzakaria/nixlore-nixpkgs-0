From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mysql84: 8.4.7 -> 8.4.8
Date: Wed, 21 Jan 2026 21:09:54 +0000
Message-ID: <482423.patch.3da0a2663c07@nixpkgs.nixlore.dev>
In-Reply-To: <482423@nixpkgs.nixlore.dev>
References: <482423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482423/commits/3da0a2663c07be0ade71e54782f3b5ef063fd6ba
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:
* CVE-2026-21968
* CVE-2026-21936
* CVE-2026-21937
* CVE-2026-21941
* CVE-2026-21948
* CVE-2026-21964

Changes:
https://dev.mysql.com/doc/relnotes/mysql/8.4/en/news-8-4-8.html
---
 pkgs/by-name/my/mysql84/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/my/mysql84/package.nix b/pkgs/by-name/my/mysql84/package.nix
index fffba61effcb..bd874c58f6e6 100644
--- a/pkgs/by-name/my/mysql84/package.nix
+++ b/pkgs/by-name/my/mysql84/package.nix
@@ -27,11 +27,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mysql";
-  version = "8.4.7";
+  version = "8.4.8";
 
   src = fetchurl {
     url = "https://dev.mysql.com/get/Downloads/MySQL-${lib.versions.majorMinor finalAttrs.version}/mysql-${finalAttrs.version}.tar.gz";
-    hash = "sha256-wL8zqUzbkI8UmuoHl6/7GxOSYszw4Ll4ehckYgdULmk=";
+    hash = "sha256-vp2Wzfh/J2lSos3ZYPEGuWCohg5GwRXtOcG18uA4eiA=";
   };
 
   nativeBuildInputs = [
