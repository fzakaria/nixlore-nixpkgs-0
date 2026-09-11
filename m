From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lenovo-legion: 0.0.22-unstable-2026-08-28 -> 0.0.26-unstable-2026-09-11
Date: Fri, 11 Sep 2026 22:10:48 +0000
Message-ID: <562408.patch.8510914bdb0f@nixpkgs.nixlore.dev>
In-Reply-To: <562408@nixpkgs.nixlore.dev>
References: <562408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562408/commits/8510914bdb0f987fda24d59657a199b675fbdd81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lenovo-legion/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lenovo-legion/package.nix b/pkgs/by-name/le/lenovo-legion/package.nix
index 7118836f0019..ede005340ddb 100644
--- a/pkgs/by-name/le/lenovo-legion/package.nix
+++ b/pkgs/by-name/le/lenovo-legion/package.nix
@@ -9,14 +9,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "lenovo-legion-app";
-  version = "0.0.22-unstable-2026-08-28";
+  version = "0.0.26-unstable-2026-09-11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "johnfanv2";
     repo = "LenovoLegionLinux";
-    rev = "3893e203332d60effea688a3043abd86046997ad";
-    hash = "sha256-e/h/n4cYw/T+6iroF0SD564MNbi6aX+usVp0+e5LNak=";
+    rev = "e3b2116714b639c852133a44398d03fc64fe9217";
+    hash = "sha256-pXu0ZKUeZumvFic4rTDcXJW7alTUDie6RR2gTqjY4BI=";
   };
 
   sourceRoot = "${src.name}/python/legion_linux";
