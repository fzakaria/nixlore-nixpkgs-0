From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.model-hosting-container-standards: 0.1.11 -> 0.1.12
Date: Wed, 17 Dec 2025 14:04:00 +0000
Message-ID: <471677.patch.749e85a1735e@nixpkgs.nixlore.dev>
In-Reply-To: <471677@nixpkgs.nixlore.dev>
References: <471677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471677/commits/749e85a1735e9ae1c0d0568ecdadbedd89864ed5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../model-hosting-container-standards/default.nix             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/model-hosting-container-standards/default.nix b/pkgs/development/python-modules/model-hosting-container-standards/default.nix
index 04d3de9bc20b..05469b5fa551 100644
--- a/pkgs/development/python-modules/model-hosting-container-standards/default.nix
+++ b/pkgs/development/python-modules/model-hosting-container-standards/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "model-hosting-container-standards";
-  version = "0.1.11";
+  version = "0.1.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "model-hosting-container-standards";
     tag = "v${version}";
-    hash = "sha256-6FVufjKPDjb8BnbI1iF9eI+/yVwwoeDGgVFK0QhQQmI=";
+    hash = "sha256-r1HdBe/JaOZVeLCOip5wsoifJRvkJpKPVWHrKPBSY1Y=";
   };
 
   sourceRoot = "${src.name}/python";
