From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytest-resource-path: 1.3.0 -> 1.4.0
Date: Sat, 30 Aug 2025 05:45:44 +0000
Message-ID: <438519.patch.fca0259098da@nixpkgs.nixlore.dev>
In-Reply-To: <438519@nixpkgs.nixlore.dev>
References: <438519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438519/commits/fca0259098da0ed2b7c4830cb5e7595f1e36462e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-resource-path/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-resource-path/default.nix b/pkgs/development/python-modules/pytest-resource-path/default.nix
index 557a9e9995a7..013a70e804bb 100644
--- a/pkgs/development/python-modules/pytest-resource-path/default.nix
+++ b/pkgs/development/python-modules/pytest-resource-path/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "pytest-resource-path";
-  version = "1.3.0";
+  version = "1.4.0";
   format = "setuptools";
   disabled = pythonOlder "3.5";
 
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "yukihiko-shinoda";
     repo = "pytest-resource-path";
     rev = "v${version}";
-    sha256 = "1siv3pk4fsabz254fdzr7c0pxy124habnbw4ym66pfk883fr96g2";
+    sha256 = "sha256-9OBO9b02RrXilXUucerQQMTaQIRXtbcKCHqwwp9tBto=";
   };
 
   postPatch = ''
