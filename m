From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_yaziPlugins.close-and-restore-tab:_0-unstable-2025-?= =?utf-8?q?05-29_=E2=86=92_0-unstable-2026-05-23?=
Date: Sun, 24 May 2026 14:37:58 +0000
Message-ID: <523634.patch.e8d5966492fa@nixpkgs.nixlore.dev>
In-Reply-To: <523634@nixpkgs.nixlore.dev>
References: <523634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523634/commits/e8d5966492fa3211fd6545bc62d47680cbab4ef3
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/MasouShizuka/close-and-restore-tab.yazi/compare/5047217e59f9c2f4aa5ae15baa92df7b3f724e67...d7638aadf1f6c4ca5ed2dbff2d3b07c6f86d9804
---
 .../ya/yazi/plugins/close-and-restore-tab/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/close-and-restore-tab/default.nix b/pkgs/by-name/ya/yazi/plugins/close-and-restore-tab/default.nix
index 97551e90107d..8f3dfbacc298 100644
--- a/pkgs/by-name/ya/yazi/plugins/close-and-restore-tab/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/close-and-restore-tab/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "close-and-restore-tab.yazi";
-  version = "0-unstable-2025-05-29";
+  version = "0-unstable-2026-05-23";
 
   src = fetchFromGitHub {
     owner = "MasouShizuka";
     repo = "close-and-restore-tab.yazi";
-    rev = "5047217e59f9c2f4aa5ae15baa92df7b3f724e67";
-    hash = "sha256-bsx6HVdB2CcKXQG+tGxY2T8Ys8TluIe6xWHhOhv4L4I=";
+    rev = "d7638aadf1f6c4ca5ed2dbff2d3b07c6f86d9804";
+    hash = "sha256-s9VOheYlUw7uqxZnd0+mN6lFghOi1shxf0DVIfn6unQ=";
   };
 
   meta = {
