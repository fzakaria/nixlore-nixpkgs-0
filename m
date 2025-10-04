From: "Logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lenovo-legion-app: 0.0.20-unstable-2025-04-01 -> 0.0.20-unstable-2025-07-11
Date: Sat, 04 Oct 2025 20:52:19 +0000
Message-ID: <448624.patch.d344bc921e63@nixpkgs.nixlore.dev>
In-Reply-To: <448624@nixpkgs.nixlore.dev>
References: <448624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448624/commits/d344bc921e6317772f274eb3c27bf23bc738115d
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lenovo-legion/app.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
index 679a739e1c27..b43f6728f55d 100644
--- a/pkgs/os-specific/linux/lenovo-legion/app.nix
+++ b/pkgs/os-specific/linux/lenovo-legion/app.nix
@@ -8,14 +8,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "lenovo-legion-app";
-  version = "0.0.20-unstable-2025-04-01";
+  version = "0.0.20-unstable-2025-07-11";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "johnfanv2";
     repo = "LenovoLegionLinux";
-    rev = "19fef88dbbb077d99052e06f3cd9a3675e7bf3aa";
-    hash = "sha256-0lQ6LyfjZ1/dc6QjB4a1aBcfxY5lIJJEonwuy9a4V4I=";
+    rev = "f559df04cc0705b2b181dfd0404110a4d1d6e2a9";
+    hash = "sha256-WXGDlykH6aBUVotmDcGZ8Y/zC8iBAv57u3hXRnfTaSo=";
   };
 
   sourceRoot = "${src.name}/python/legion_linux";
