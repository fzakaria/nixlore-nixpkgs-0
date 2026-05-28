From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_yaziPlugins.keep-preferences:_0-unstable-2026-05-15?= =?utf-8?q?_=E2=86=92_0-unstable-2026-05-25?=
Date: Thu, 28 May 2026 17:59:39 +0000
Message-ID: <525277.patch.8d09a1edb6a0@nixpkgs.nixlore.dev>
In-Reply-To: <525277@nixpkgs.nixlore.dev>
References: <525277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525277/commits/8d09a1edb6a0866c91f3afce107f45dc3c33ef58
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/XYenon/keep-preferences.yazi/compare/f6656322e059df2384b1e3b37461e362438879f9...45d93faa8f1da3f4c2fabf68398204fd576705f7
---
 pkgs/by-name/ya/yazi/plugins/keep-preferences/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/keep-preferences/default.nix b/pkgs/by-name/ya/yazi/plugins/keep-preferences/default.nix
index 7863a75453fc..44495c862b37 100644
--- a/pkgs/by-name/ya/yazi/plugins/keep-preferences/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/keep-preferences/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "keep-preferences.yazi";
-  version = "0-unstable-2026-05-15";
+  version = "0-unstable-2026-05-25";
 
   src = fetchFromGitHub {
     owner = "XYenon";
     repo = "keep-preferences.yazi";
-    rev = "f6656322e059df2384b1e3b37461e362438879f9";
-    hash = "sha256-eRlF78sixUVHWuYFml65xY7W0rKGDholqpggUuatd1c=";
+    rev = "45d93faa8f1da3f4c2fabf68398204fd576705f7";
+    hash = "sha256-uNReRmj9slKE/7WYA0gfE5eTO60CdFrFMH1/V3GwvFg=";
   };
 
   meta = {
