From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deepl: 1.33.0 -> 2.0.0
Date: Wed, 25 Nov 2026 12:09:07 +0000
Message-ID: <593024.patch.c94999fb31c1@nixpkgs.nixlore.dev>
In-Reply-To: <593024@nixpkgs.nixlore.dev>
References: <593024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593024/commits/c94999fb31c16ff4c58f2b3f6a6ec435807f11e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deepl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/deepl/default.nix b/pkgs/development/python-modules/deepl/default.nix
index f9a6534a9768..4e8eee4524c3 100644
--- a/pkgs/development/python-modules/deepl/default.nix
+++ b/pkgs/development/python-modules/deepl/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "deepl";
-  version = "1.33.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-3ewzD8e2F0BhMf7YETf9O7Q9G64D7L1IyLjpy1hR4wM=";
+    hash = "sha256-SvzNGYMomWr9E4CMHYORSr62kCMN7DFW+NaLsG5PP+4=";
   };
 
   build-system = [ poetry-core ];
