From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lenovo-legion: 0.0.22-unstable-2026-08-21 -> 0.0.22-unstable-2026-08-28
Date: Mon, 31 Aug 2026 22:02:45 +0000
Message-ID: <558592.patch.97ff8588835f@nixpkgs.nixlore.dev>
In-Reply-To: <558592@nixpkgs.nixlore.dev>
References: <558592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558592/commits/97ff8588835fe0817e238c542bc35c1c10e4b716
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lenovo-legion/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lenovo-legion/package.nix b/pkgs/by-name/le/lenovo-legion/package.nix
index a43b91095cf0..7118836f0019 100644
--- a/pkgs/by-name/le/lenovo-legion/package.nix
+++ b/pkgs/by-name/le/lenovo-legion/package.nix
@@ -9,14 +9,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "lenovo-legion-app";
-  version = "0.0.22-unstable-2026-08-21";
+  version = "0.0.22-unstable-2026-08-28";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "johnfanv2";
     repo = "LenovoLegionLinux";
-    rev = "2539d5923076bebaee7db014930b22a666a1c5e9";
-    hash = "sha256-BbmPOwsQ/S+UQWI9103jDDunHA67xTJgpV+afQZDpH4=";
+    rev = "3893e203332d60effea688a3043abd86046997ad";
+    hash = "sha256-e/h/n4cYw/T+6iroF0SD564MNbi6aX+usVp0+e5LNak=";
   };
 
   sourceRoot = "${src.name}/python/legion_linux";
