From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.weheat: 2025.6.10 -> 2025.11.24
Date: Thu, 18 Dec 2025 11:16:01 +0000
Message-ID: <471974.patch.e5c1bc492edb@nixpkgs.nixlore.dev>
In-Reply-To: <471974@nixpkgs.nixlore.dev>
References: <471974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471974/commits/e5c1bc492edb50248d2736ea998cf496cc7bea0f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wefabricate/wh-python/compare/2025.6.10...2025.11.24

Changelog: https://github.com/wefabricate/wh-python/releases/tag/2025.11.24
---
 pkgs/development/python-modules/weheat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/weheat/default.nix b/pkgs/development/python-modules/weheat/default.nix
index 44a6e1715883..8f29da3929ed 100644
--- a/pkgs/development/python-modules/weheat/default.nix
+++ b/pkgs/development/python-modules/weheat/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "weheat";
-  version = "2025.6.10";
+  version = "2025.11.24";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wefabricate";
     repo = "wh-python";
     tag = version;
-    hash = "sha256-CBW+LehZPZCHZ2zFeCOWwNAVlGcGdKQ5XgmCOv8jr5Q=";
+    hash = "sha256-YT919b5zgB+iHsMz8WihGKOQv6Gwzy8RgUpvlV9ob3I=";
   };
 
   build-system = [ setuptools ];
