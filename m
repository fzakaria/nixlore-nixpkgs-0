From: "diffy" <hello@different-name.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.srctools: 2.6.0 -> 2.6.1
Date: Sun, 07 Sep 2025 00:21:59 +0000
Message-ID: <440792.patch.b1451daa1fbe@nixpkgs.nixlore.dev>
In-Reply-To: <440792@nixpkgs.nixlore.dev>
References: <440792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440792/commits/b1451daa1fbed9ed0aafeefd0e42758db25a9f95
X-GitHub-Login: different-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/srctools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/srctools/default.nix b/pkgs/development/python-modules/srctools/default.nix
index 7d6de7ff2184..8855015a5679 100644
--- a/pkgs/development/python-modules/srctools/default.nix
+++ b/pkgs/development/python-modules/srctools/default.nix
@@ -14,7 +14,7 @@
 }:
 let
   pname = "srctools";
-  version = "2.6.0";
+  version = "2.6.1";
 in
 buildPythonPackage {
   inherit pname version;
@@ -22,7 +22,7 @@ buildPythonPackage {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-QHPRSgu3i443kLeLeJXVpPP0hqMbsi4lScAYHrrfWEM=";
+    hash = "sha256-EPdK8IALfcPhfzHiAR2FC821Z0Igkik9+mpky3eIsoM=";
   };
 
   build-system = [
