From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.docling-parse: 7.8.1 -> 7.17.0
Date: Sun, 09 Aug 2026 11:38:19 +0000
Message-ID: <550749.patch.7dc3f122d746@nixpkgs.nixlore.dev>
In-Reply-To: <550749@nixpkgs.nixlore.dev>
References: <550749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550749/commits/7dc3f122d746851ebe669e468a6e8226ab1b8cb2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docling-parse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docling-parse/default.nix b/pkgs/development/python-modules/docling-parse/default.nix
index 549b155ff045..c0b9c8dc84f3 100644
--- a/pkgs/development/python-modules/docling-parse/default.nix
+++ b/pkgs/development/python-modules/docling-parse/default.nix
@@ -32,7 +32,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "docling-parse";
-  version = "7.8.1";
+  version = "7.17.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -40,7 +40,7 @@ buildPythonPackage (finalAttrs: {
     owner = "docling-project";
     repo = "docling-parse";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WTXWIJWwxfBdPnoCvo1sq7o9itG/MUX3FNz1GGtvaVo=";
+    hash = "sha256-726MfpqCLwn50OyU65fwZCWnTXpebmMWzoyp7Ou0xQ8=";
   };
 
   # cibuildwheel and delocate are listed as build-system dependencies but are only used in CI to
