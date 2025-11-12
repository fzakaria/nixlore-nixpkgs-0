From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pyroaring: 1.0.0 -> 1.0.1
Date: Wed, 12 Nov 2025 23:04:35 +0000
Message-ID: <461070.patch.9ffc37614964@nixpkgs.nixlore.dev>
In-Reply-To: <461070@nixpkgs.nixlore.dev>
References: <461070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461070/commits/9ffc376149649c314ba817d21920914176c7915e
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6d24eeac332e828fd546bd6971af46a6ce7f6cae)
---
 pkgs/development/python-modules/pyroaring/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyroaring/default.nix b/pkgs/development/python-modules/pyroaring/default.nix
index fd39cf6b688e..92872b04233e 100644
--- a/pkgs/development/python-modules/pyroaring/default.nix
+++ b/pkgs/development/python-modules/pyroaring/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyroaring";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Ezibenroc";
     repo = "PyRoaringBitMap";
     tag = version;
-    hash = "sha256-pnANvqyQ5DpG4NWSgWkAkXvSNLO67nfa97nEz3fYf1Y=";
+    hash = "sha256-Zs/MO1R4iBHDfTRVizMl6KyEWI6k2iDX7jAkBZs7kZE=";
   };
 
   build-system = [
@@ -35,7 +35,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python library for handling efficiently sorted integer sets";
     homepage = "https://github.com/Ezibenroc/PyRoaringBitMap";
-    changelog = "https://github.com/Ezibenroc/PyRoaringBitMap/releases/tag/${version}";
+    changelog = "https://github.com/Ezibenroc/PyRoaringBitMap/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ drupol ];
   };
