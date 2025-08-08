From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mysql84: 8.4.5 -> 8.4.6
Date: Fri, 08 Aug 2025 10:19:49 +0000
Message-ID: <431975.patch.f49d03ac7b77@nixpkgs.nixlore.dev>
In-Reply-To: <431975@nixpkgs.nixlore.dev>
References: <431975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431975/commits/f49d03ac7b772c2634e8ddbce186a8e9c1d1100c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-50078, CVE-2025-50082, CVE-2025-50083, CVE-2025-50085,
CVE-2025-50077, CVE-2025-50092, CVE-2025-50099, CVE-2025-50086,
CVE-2025-50093, CVE-2025-50094, CVE-2025-50079, CVE-2025-50084,
CVE-2025-50087, CVE-2025-50091, CVE-2025-50101, CVE-2025-50102,
CVE-2025-50097, CVE-2025-50080, CVE-2025-50096, CVE-2025-50081,
CVE-2025-50104, CVE-2025-50098 and CVE-2025-50100.
https://www.oracle.com/security-alerts/cpujul2025.html#AppendixMSQL

Changes:
https://dev.mysql.com/doc/relnotes/mysql/8.4/en/news-8-4-6.html
(cherry picked from commit 8608f6e7b3321d8319230cf869a0dad96255479b)
---
 pkgs/by-name/my/mysql84/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/my/mysql84/package.nix b/pkgs/by-name/my/mysql84/package.nix
index 02131a505d20..dfc07e36b6f7 100644
--- a/pkgs/by-name/my/mysql84/package.nix
+++ b/pkgs/by-name/my/mysql84/package.nix
@@ -27,11 +27,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mysql";
-  version = "8.4.5";
+  version = "8.4.6";
 
   src = fetchurl {
     url = "https://dev.mysql.com/get/Downloads/MySQL-${lib.versions.majorMinor finalAttrs.version}/mysql-${finalAttrs.version}.tar.gz";
-    hash = "sha256-U2OVkqcgpxn9+t8skhuUfqyGwG4zMgLkdmeFKleBvRo=";
+    hash = "sha256-oeUj3IvpbRilreEGmYZhKFygG29bRsCLJlQRDkDfL7c=";
   };
 
   nativeBuildInputs = [
