From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/6]_yaziPlugins.restore:_0-unstable-2026-07-22_?= =?utf-8?q?=E2=86=92_0-unstable-2026-09-08?=
Date: Thu, 10 Sep 2026 10:59:00 +0000
Message-ID: <561884.patch.089e4a341ce6@nixpkgs.nixlore.dev>
In-Reply-To: <561884@nixpkgs.nixlore.dev>
References: <561884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561884/commits/089e4a341ce6876a8de9ef6fd1e058906fd12f46
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/boydaihungst/restore.yazi/compare/7bfcfcbda078b7e51d1ff9a62db9c654a3952fa4...864dd054e0c8029dc90e8a62067945cf053d6533
---
 pkgs/by-name/ya/yazi/plugins/restore/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/restore/default.nix b/pkgs/by-name/ya/yazi/plugins/restore/default.nix
index 9b6fd1544a70..3c224bd7d0bd 100644
--- a/pkgs/by-name/ya/yazi/plugins/restore/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/restore/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "restore.yazi";
-  version = "0-unstable-2026-07-22";
+  version = "0-unstable-2026-09-08";
 
   src = fetchFromGitHub {
     owner = "boydaihungst";
     repo = "restore.yazi";
-    rev = "7bfcfcbda078b7e51d1ff9a62db9c654a3952fa4";
-    hash = "sha256-pmyS1rU5C6U9LloGoDFB8s6GwoMqG1Jve5OFooI64tU=";
+    rev = "864dd054e0c8029dc90e8a62067945cf053d6533";
+    hash = "sha256-HRnHjCTvcuX0R2uDQQRqCF8sWtIquSyt8veSgk7MTqk=";
   };
 
   meta = {
