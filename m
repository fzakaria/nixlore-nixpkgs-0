From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydriller: 2.10 -> 2.11
Date: Fri, 04 Sep 2026 08:20:18 +0000
Message-ID: <559796.patch.a5eac1af8e9c@nixpkgs.nixlore.dev>
In-Reply-To: <559796@nixpkgs.nixlore.dev>
References: <559796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559796/commits/a5eac1af8e9cf1aa3099f7b4ba9d7a890bfdc458
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydriller/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydriller/default.nix b/pkgs/development/python-modules/pydriller/default.nix
index f75b2fb31297..ceafee9cdffb 100644
--- a/pkgs/development/python-modules/pydriller/default.nix
+++ b/pkgs/development/python-modules/pydriller/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "pydriller";
-  version = "2.10";
+  version = "2.11";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "ishepard";
     repo = "pydriller";
     tag = version;
-    hash = "sha256-Ooyn0Fjtz4J+BM+/LfknvRHTxnqDBxXVH4V9eNcDSTE=";
+    hash = "sha256-p4caHh95PnmWLC2fiSX8BCxfLymxSUUNIdxIWOc8O5w=";
   };
 
   build-system = [ setuptools ];
