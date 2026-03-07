From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysyncthru: 0.8.0 -> 0.10.1
Date: Sat, 07 Mar 2026 04:36:40 +0000
Message-ID: <497446.patch.d95b7b9311af@nixpkgs.nixlore.dev>
In-Reply-To: <497446@nixpkgs.nixlore.dev>
References: <497446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497446/commits/d95b7b9311afb92db0e7bd0c5c6ba9211c69dc7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysyncthru/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysyncthru/default.nix b/pkgs/development/python-modules/pysyncthru/default.nix
index b00019514c36..40d1bca3432f 100644
--- a/pkgs/development/python-modules/pysyncthru/default.nix
+++ b/pkgs/development/python-modules/pysyncthru/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "pysyncthru";
-  version = "0.8.0";
+  version = "0.10.1";
 
   pyproject = true;
 
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "nielstron";
     repo = "pysyncthru";
     tag = version;
-    hash = "sha256-Zije1WzfgIU9pT0H7T/Mx+5gEBCsRgMLkfsa/KB0YtI=";
+    hash = "sha256-IJfj65p80Q4LwWkGV0A0QPtK2+FPkNVz9/WaNGzgTy8=";
   };
 
   nativeBuildInputs = [ setuptools ];
