From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stackit-core: 0.3.1 -> 0.4.0
Date: Mon, 02 Nov 2026 15:42:21 +0000
Message-ID: <582285.patch.1c95188a1384@nixpkgs.nixlore.dev>
In-Reply-To: <582285@nixpkgs.nixlore.dev>
References: <582285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582285/commits/1c95188a1384ad7303bb9b9974297ce84d84ed54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stackit-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stackit-core/default.nix b/pkgs/development/python-modules/stackit-core/default.nix
index dd96421b46a1..019dbfb79e92 100644
--- a/pkgs/development/python-modules/stackit-core/default.nix
+++ b/pkgs/development/python-modules/stackit-core/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "stackit-core";
-  version = "0.3.1";
+  version = "0.4.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "stackit_core";
     inherit (finalAttrs) version;
-    hash = "sha256-YWmYZbYK7Kh3hD6AcsrDgzuOP0acBDswZQfsyWYSQwE=";
+    hash = "sha256-ZwoH9kDCroAiuK5Adkkd8se29bLRL0x+EObMsH4R8iA=";
   };
 
   build-system = [ hatchling ];
