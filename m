From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydriller: 2.9 -> 2.10
Date: Thu, 02 Jul 2026 06:03:24 +0000
Message-ID: <537688.patch.9fb85a540087@nixpkgs.nixlore.dev>
In-Reply-To: <537688@nixpkgs.nixlore.dev>
References: <537688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537688/commits/9fb85a540087ba300de563e364d851431a0f6af6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydriller/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydriller/default.nix b/pkgs/development/python-modules/pydriller/default.nix
index c5c5c38a438f..f75b2fb31297 100644
--- a/pkgs/development/python-modules/pydriller/default.nix
+++ b/pkgs/development/python-modules/pydriller/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "pydriller";
-  version = "2.9";
+  version = "2.10";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "ishepard";
     repo = "pydriller";
     tag = version;
-    hash = "sha256-Al81olowYgN/8xIh6ForQHibgy4qy5ivh7YJGm+lGIE=";
+    hash = "sha256-Ooyn0Fjtz4J+BM+/LfknvRHTxnqDBxXVH4V9eNcDSTE=";
   };
 
   build-system = [ setuptools ];
