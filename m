From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/4]_yaziPlugins.gvfs:_0-unstable-2026-03-29_=E2=86=92_0?= =?utf-8?q?-unstable-2026-07-13?=
Date: Thu, 16 Jul 2026 15:27:00 +0000
Message-ID: <542624.patch.edca056e2a68@nixpkgs.nixlore.dev>
In-Reply-To: <542624@nixpkgs.nixlore.dev>
References: <542624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542624/commits/edca056e2a681ec3112e361402142e973a9e6006
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/boydaihungst/gvfs.yazi/compare/3abc0a258f9d7aeaa453a2d0d6e103c5a305953d...c5a0bb924eceeeb8b44bfc00aba0a97ba0287fa3
---
 pkgs/by-name/ya/yazi/plugins/gvfs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix b/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix
index 078da3e2925f..beeec6c593ab 100644
--- a/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "gvfs.yazi";
-  version = "0-unstable-2026-03-29";
+  version = "0-unstable-2026-07-13";
 
   src = fetchFromGitHub {
     owner = "boydaihungst";
     repo = "gvfs.yazi";
-    rev = "3abc0a258f9d7aeaa453a2d0d6e103c5a305953d";
-    hash = "sha256-UHneVJ+YXyDuPrZS+PZbs9n9h+VN5M2QG36FdprBkJc=";
+    rev = "c5a0bb924eceeeb8b44bfc00aba0a97ba0287fa3";
+    hash = "sha256-hSHEN/F4uc1FFScB5lLRAKryLwP+O7I9vgEgobGbQyw=";
   };
 
   meta = {
