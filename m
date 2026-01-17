From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lasuite-docs-frontend: 4.2.0 -> 4.4.0
Date: Sat, 17 Jan 2026 17:08:01 +0000
Message-ID: <481092.patch.d8e4954496a2@nixpkgs.nixlore.dev>
In-Reply-To: <481092@nixpkgs.nixlore.dev>
References: <481092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481092/commits/d8e4954496a202d60495f3a24c1d8467ddc2719f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/suitenumerique/docs/blob/v4.4.0/CHANGELOG.md
https://github.com/suitenumerique/docs/security/advisories/GHSA-4rwv-ghwh-9rv6

Fixes: CVE-2026-22867
(cherry picked from commit 194a70d8f64602401a9e4882d005c702a2889c27)
---
 pkgs/by-name/la/lasuite-docs-frontend/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lasuite-docs-frontend/package.nix b/pkgs/by-name/la/lasuite-docs-frontend/package.nix
index d250ae13ed21..64dbe9867d8a 100644
--- a/pkgs/by-name/la/lasuite-docs-frontend/package.nix
+++ b/pkgs/by-name/la/lasuite-docs-frontend/package.nix
@@ -12,20 +12,20 @@
 
 stdenv.mkDerivation rec {
   pname = "lasuite-docs-frontend";
-  version = "4.2.0";
+  version = "4.4.0";
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "docs";
     tag = "v${version}";
-    hash = "sha256-BQ2vJIEXS51dBkqdmKUuLB6hM8QRJW0zVDayYt8Pe+w=";
+    hash = "sha256-Cm/Ch7dBKInQYPFGfSlSMLgj8uQR6E3S+6gCFUyvFSU=";
   };
 
   sourceRoot = "source/src/frontend";
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${src}/src/frontend/yarn.lock";
-    hash = "sha256-tttq1Tp6BZ30cJJgRBoHaBJesmqhkFNuk9tftitGNVw=";
+    hash = "sha256-JacPecJvdyATea8o1jQOxY9Gzx4kH+HLqE0eq03dzjg=";
   };
 
   nativeBuildInputs = [
