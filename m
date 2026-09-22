From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lenovo-legion: 0.0.26-unstable-2026-09-11 -> 0.0.31-unstable-2026-09-21
Date: Tue, 22 Sep 2026 00:38:01 +0000
Message-ID: <565680.patch.1837028bea46@nixpkgs.nixlore.dev>
In-Reply-To: <565680@nixpkgs.nixlore.dev>
References: <565680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565680/commits/1837028bea46c2abd086bad72cd60c3fc8a71871
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lenovo-legion/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lenovo-legion/package.nix b/pkgs/by-name/le/lenovo-legion/package.nix
index ede005340ddb..4fe9f7811a31 100644
--- a/pkgs/by-name/le/lenovo-legion/package.nix
+++ b/pkgs/by-name/le/lenovo-legion/package.nix
@@ -9,14 +9,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "lenovo-legion-app";
-  version = "0.0.26-unstable-2026-09-11";
+  version = "0.0.31-unstable-2026-09-21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "johnfanv2";
     repo = "LenovoLegionLinux";
-    rev = "e3b2116714b639c852133a44398d03fc64fe9217";
-    hash = "sha256-pXu0ZKUeZumvFic4rTDcXJW7alTUDie6RR2gTqjY4BI=";
+    rev = "877b826306241e0f6731cfd2c67c80ed6dc02560";
+    hash = "sha256-GAPJK2+eIlpfwg8Mw13TGVCeOdVHJ40evpJbid4pD6g=";
   };
 
   sourceRoot = "${src.name}/python/legion_linux";
