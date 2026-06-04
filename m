From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/3]_yaziPlugins.close-and-restore-tab:_0-unstable-2026-?= =?utf-8?q?05-23_=E2=86=92_0-unstable-2026-05-30?=
Date: Thu, 04 Jun 2026 15:25:34 +0000
Message-ID: <528001.patch.ee6ccf5af7a5@nixpkgs.nixlore.dev>
In-Reply-To: <528001@nixpkgs.nixlore.dev>
References: <528001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528001/commits/ee6ccf5af7a5255acc20403c502b27c21348ed33
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/MasouShizuka/close-and-restore-tab.yazi/compare/d7638aadf1f6c4ca5ed2dbff2d3b07c6f86d9804...b2153bc68696edc8e17fc90e73310e274035c674
---
 .../ya/yazi/plugins/close-and-restore-tab/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/close-and-restore-tab/default.nix b/pkgs/by-name/ya/yazi/plugins/close-and-restore-tab/default.nix
index 8f3dfbacc298..6a5e416f436f 100644
--- a/pkgs/by-name/ya/yazi/plugins/close-and-restore-tab/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/close-and-restore-tab/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "close-and-restore-tab.yazi";
-  version = "0-unstable-2026-05-23";
+  version = "0-unstable-2026-05-30";
 
   src = fetchFromGitHub {
     owner = "MasouShizuka";
     repo = "close-and-restore-tab.yazi";
-    rev = "d7638aadf1f6c4ca5ed2dbff2d3b07c6f86d9804";
-    hash = "sha256-s9VOheYlUw7uqxZnd0+mN6lFghOi1shxf0DVIfn6unQ=";
+    rev = "b2153bc68696edc8e17fc90e73310e274035c674";
+    hash = "sha256-3bcnXXYfmvJGxxVKEHAy3so1KRFr1oIdj01A8WIU5VM=";
   };
 
   meta = {
