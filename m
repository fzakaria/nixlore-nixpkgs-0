From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.model-hosting-container-standards: 0.1.9 -> 0.1.11
Date: Thu, 11 Dec 2025 19:36:12 +0000
Message-ID: <469956.patch.eb1ffa7c2ba6@nixpkgs.nixlore.dev>
In-Reply-To: <469956@nixpkgs.nixlore.dev>
References: <469956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469956/commits/eb1ffa7c2ba6fbe526eb93de353d09954624f46c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../model-hosting-container-standards/default.nix             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/model-hosting-container-standards/default.nix b/pkgs/development/python-modules/model-hosting-container-standards/default.nix
index 369e1ff00cf8..04d3de9bc20b 100644
--- a/pkgs/development/python-modules/model-hosting-container-standards/default.nix
+++ b/pkgs/development/python-modules/model-hosting-container-standards/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "model-hosting-container-standards";
-  version = "0.1.9";
+  version = "0.1.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "model-hosting-container-standards";
     tag = "v${version}";
-    hash = "sha256-iy7lPtMM2J/zC1TUB5Eydtesy4JsjWTjACNlDhfSPA8=";
+    hash = "sha256-6FVufjKPDjb8BnbI1iF9eI+/yVwwoeDGgVFK0QhQQmI=";
   };
 
   sourceRoot = "${src.name}/python";
