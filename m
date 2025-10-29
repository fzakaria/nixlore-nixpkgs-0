From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mysql80: 8.0.43 -> 8.0.44
Date: Wed, 29 Oct 2025 06:49:22 +0000
Message-ID: <456674.patch.8ed8259784b6@nixpkgs.nixlore.dev>
In-Reply-To: <456674@nixpkgs.nixlore.dev>
References: <456674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456674/commits/8ed8259784b6e759d8d34dec7f723d549890a30c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:
* CVE-2025-53054
* CVE-2025-53053
* CVE-2025-53044
* CVE-2025-53045
* CVE-2025-53062
* CVE-2025-53069
* CVE-2025-53040
* CVE-2025-53042

https://www.oracle.com/security-alerts/cpuoct2025.html#AppendixMSQL

Changes:
https://dev.mysql.com/doc/relnotes/mysql/8.0/en/news-8-0-44.html
(cherry picked from commit 7016a28fa7cafca9e2e60fe16eb674bd2f56a850)
---
 pkgs/servers/sql/mysql/8.0.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/mysql/8.0.x.nix b/pkgs/servers/sql/mysql/8.0.x.nix
index 3345c368a6da..9b158fad46d6 100644
--- a/pkgs/servers/sql/mysql/8.0.x.nix
+++ b/pkgs/servers/sql/mysql/8.0.x.nix
@@ -30,11 +30,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mysql";
-  version = "8.0.43";
+  version = "8.0.44";
 
   src = fetchurl {
     url = "https://dev.mysql.com/get/Downloads/MySQL-${lib.versions.majorMinor finalAttrs.version}/mysql-${finalAttrs.version}.tar.gz";
-    hash = "sha256-diUKgQFch49iUhz68w3/DqmyUJeNKx3/AHQIo5jV25M=";
+    hash = "sha256-YJUi7R/vzlqziN7CXg0bzhMjgtom4rd7aPB0HApkE1Y=";
   };
 
   nativeBuildInputs = [
