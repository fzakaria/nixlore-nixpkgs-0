From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langgraph-runtime-inmem: 0.37.1 -> 0.38.1
Date: Mon, 16 Nov 2026 23:29:00 +0000
Message-ID: <589231.patch.da6aa6304da5@nixpkgs.nixlore.dev>
In-Reply-To: <589231@nixpkgs.nixlore.dev>
References: <589231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589231/commits/da6aa6304da531814ac2735665fe73f179fbd659
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langgraph-runtime-inmem/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix b/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix
index 5b0339083331..864897edb767 100644
--- a/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix
+++ b/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langgraph-runtime-inmem";
-  version = "0.37.1";
+  version = "0.38.1";
   pyproject = true;
 
   # Not available in any repository
   src = fetchPypi {
     pname = "langgraph_runtime_inmem";
     inherit (finalAttrs) version;
-    hash = "sha256-xSpRBdBVmZSzySGKZ+7j50a2Xre0DXMeu32HJHaDOV8=";
+    hash = "sha256-jaxoz5++t/YgSsQ4TWnOgAvIPjvmxAfmFMlU4eDB7ac=";
   };
 
   build-system = [ hatchling ];
