From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_6/6]_yaziPlugins.smart-filter:_0-unstable-2025-12-29_?= =?utf-8?q?=E2=86=92_0-unstable-2026-07-04?=
Date: Mon, 06 Jul 2026 16:21:04 +0000
Message-ID: <539004.patch.b0b6799f9f78@nixpkgs.nixlore.dev>
In-Reply-To: <539004@nixpkgs.nixlore.dev>
References: <539004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539004/commits/b0b6799f9f78511a6c67ccdf261558c091a45aa4
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/yazi-rs/plugins/compare/517619af126f25f3da096ff156ce46b561b54be3...5d461d85908338371b9433ab6c29707bee3a813b
---
 pkgs/by-name/ya/yazi/plugins/smart-filter/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/smart-filter/default.nix b/pkgs/by-name/ya/yazi/plugins/smart-filter/default.nix
index 66717f54aeb2..e91d67d2d9c7 100644
--- a/pkgs/by-name/ya/yazi/plugins/smart-filter/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/smart-filter/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "smart-filter.yazi";
-  version = "0-unstable-2025-12-29";
+  version = "0-unstable-2026-07-04";
 
   src = fetchFromGitHub {
     owner = "yazi-rs";
     repo = "plugins";
-    rev = "517619af126f25f3da096ff156ce46b561b54be3";
-    hash = "sha256-j7fsUmx2nK4Tyj5KCamcCmfs99K6duV+okf8NvzccsI=";
+    rev = "5d461d85908338371b9433ab6c29707bee3a813b";
+    hash = "sha256-vRElXxEe2Am7p6SoxJ7g8GSaka7/4/yZ2zfiOOqUR2I=";
   };
 
   meta = {
