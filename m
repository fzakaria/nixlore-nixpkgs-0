From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lenovo-legion: 0.0.33-unstable-2026-09-30 -> 0.1.2-unstable-2026-10-12
Date: Tue, 13 Oct 2026 12:33:28 +0000
Message-ID: <573580.patch.e46f591a357d@nixpkgs.nixlore.dev>
In-Reply-To: <573580@nixpkgs.nixlore.dev>
References: <573580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573580/commits/e46f591a357da831a53d4ec18cd73cfdc1f78f3c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lenovo-legion/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lenovo-legion/package.nix b/pkgs/by-name/le/lenovo-legion/package.nix
index 904462561efa..619b8c49fb07 100644
--- a/pkgs/by-name/le/lenovo-legion/package.nix
+++ b/pkgs/by-name/le/lenovo-legion/package.nix
@@ -9,14 +9,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "lenovo-legion-app";
-  version = "0.0.33-unstable-2026-09-30";
+  version = "0.1.2-unstable-2026-10-12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "johnfanv2";
     repo = "LenovoLegionLinux";
-    rev = "f68ba248fb24b995f87e2fb01b58f9ac71e8b75c";
-    hash = "sha256-T7tggq2INHCtC+0qXF4sZn/bFSv2KHMdMlx3CztPBGc=";
+    rev = "6cf67c3d9db5b9d00c47485bad6c005657df4c1e";
+    hash = "sha256-Bk+3beM2jTwv9uNABAzFmbQrAhkxwNL/VYh8jtMnnbA=";
   };
 
   sourceRoot = "${src.name}/python/legion_linux";
