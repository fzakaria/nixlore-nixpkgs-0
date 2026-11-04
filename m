From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langgraph-runtime-inmem: 0.36.6 -> 0.37.1
Date: Wed, 04 Nov 2026 22:39:54 +0000
Message-ID: <583355.patch.eea97e9c3ef7@nixpkgs.nixlore.dev>
In-Reply-To: <583355@nixpkgs.nixlore.dev>
References: <583355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583355/commits/eea97e9c3ef7b8a29c9c0c8d7e3f1469582da215
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langgraph-runtime-inmem/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix b/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix
index 7e01ea191b20..26e57fbe3f2b 100644
--- a/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix
+++ b/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langgraph-runtime-inmem";
-  version = "0.36.6";
+  version = "0.37.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "langgraph_runtime_inmem";
     inherit (finalAttrs) version;
-    hash = "sha256-r0rJT0PREJU/kzzKj46eP13W4bWBdFK2b/F6exRgKjA=";
+    hash = "sha256-xSpRBdBVmZSzySGKZ+7j50a2Xre0DXMeu32HJHaDOV8=";
   };
 
   build-system = [ hatchling ];
