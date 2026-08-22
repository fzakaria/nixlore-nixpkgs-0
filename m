From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lenovo-legion: 0.0.21-unstable-2026-08-07 -> 0.0.22-unstable-2026-08-21
Date: Sat, 22 Aug 2026 04:01:16 +0000
Message-ID: <555285.patch.6b308b76f941@nixpkgs.nixlore.dev>
In-Reply-To: <555285@nixpkgs.nixlore.dev>
References: <555285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555285/commits/6b308b76f941a166592a90ca4a896ee992a8630f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lenovo-legion/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lenovo-legion/package.nix b/pkgs/by-name/le/lenovo-legion/package.nix
index e7ef0e1f24ea..a43b91095cf0 100644
--- a/pkgs/by-name/le/lenovo-legion/package.nix
+++ b/pkgs/by-name/le/lenovo-legion/package.nix
@@ -9,14 +9,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "lenovo-legion-app";
-  version = "0.0.21-unstable-2026-08-07";
+  version = "0.0.22-unstable-2026-08-21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "johnfanv2";
     repo = "LenovoLegionLinux";
-    rev = "2b5d6b4c9a3f3ea2702c38c9b1040c8d5d0a8e67";
-    hash = "sha256-T9h95N0sJPxtGI03qbuCgolH0cQely90ZO7Aeq+kIHg=";
+    rev = "2539d5923076bebaee7db014930b22a666a1c5e9";
+    hash = "sha256-BbmPOwsQ/S+UQWI9103jDDunHA67xTJgpV+afQZDpH4=";
   };
 
   sourceRoot = "${src.name}/python/legion_linux";
