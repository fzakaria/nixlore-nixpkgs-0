From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lenovo-legion: 0.0.31-unstable-2026-09-21 -> 0.0.33-unstable-2026-09-30
Date: Fri, 02 Oct 2026 03:56:46 +0000
Message-ID: <569281.patch.24400b888f53@nixpkgs.nixlore.dev>
In-Reply-To: <569281@nixpkgs.nixlore.dev>
References: <569281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569281/commits/24400b888f5317f085489f218d882d8e05fd61ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lenovo-legion/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lenovo-legion/package.nix b/pkgs/by-name/le/lenovo-legion/package.nix
index 4fe9f7811a31..904462561efa 100644
--- a/pkgs/by-name/le/lenovo-legion/package.nix
+++ b/pkgs/by-name/le/lenovo-legion/package.nix
@@ -9,14 +9,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "lenovo-legion-app";
-  version = "0.0.31-unstable-2026-09-21";
+  version = "0.0.33-unstable-2026-09-30";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "johnfanv2";
     repo = "LenovoLegionLinux";
-    rev = "877b826306241e0f6731cfd2c67c80ed6dc02560";
-    hash = "sha256-GAPJK2+eIlpfwg8Mw13TGVCeOdVHJ40evpJbid4pD6g=";
+    rev = "f68ba248fb24b995f87e2fb01b58f9ac71e8b75c";
+    hash = "sha256-T7tggq2INHCtC+0qXF4sZn/bFSv2KHMdMlx3CztPBGc=";
   };
 
   sourceRoot = "${src.name}/python/legion_linux";
