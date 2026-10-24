From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langgraph-runtime-inmem: 0.36.0 -> 0.36.6
Date: Sat, 24 Oct 2026 02:40:40 +0000
Message-ID: <578142.patch.5727d915a163@nixpkgs.nixlore.dev>
In-Reply-To: <578142@nixpkgs.nixlore.dev>
References: <578142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578142/commits/5727d915a1634d67de656ff545a9847b3f67db1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langgraph-runtime-inmem/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix b/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix
index 6907c9e99464..7e01ea191b20 100644
--- a/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix
+++ b/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langgraph-runtime-inmem";
-  version = "0.36.0";
+  version = "0.36.6";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "langgraph_runtime_inmem";
     inherit (finalAttrs) version;
-    hash = "sha256-RvcxO6f43XWeaLQ15En6P2qcZYlYm5UHOBqttr3sGgM=";
+    hash = "sha256-r0rJT0PREJU/kzzKj46eP13W4bWBdFK2b/F6exRgKjA=";
   };
 
   build-system = [ hatchling ];
