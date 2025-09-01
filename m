From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.docx2python: 3.0.0 -> 3.3.0
Date: Mon, 01 Sep 2025 13:44:28 +0000
Message-ID: <439194.patch.16f29026f0e4@nixpkgs.nixlore.dev>
In-Reply-To: <439194@nixpkgs.nixlore.dev>
References: <439194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439194/commits/16f29026f0e4ba55490c78d24ef8df5e46454585
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docx2python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docx2python/default.nix b/pkgs/development/python-modules/docx2python/default.nix
index b8c005c1b74f..c709a3d3bc5b 100644
--- a/pkgs/development/python-modules/docx2python/default.nix
+++ b/pkgs/development/python-modules/docx2python/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "docx2python";
-  version = "3.0.0";
+  version = "3.3.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "ShayHill";
     repo = "docx2python";
     tag = version;
-    hash = "sha256-ucLDdfmLAWcGunOKvh8tBQknXTPI1qOqyXgVGjQOGoQ=";
+    hash = "sha256-u1zOMfYMhmBsvUcfG7UEMvKT9U5XEkBalGtMOgN8RCU=";
   };
 
   build-system = [
