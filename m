From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_02/13]_yaziPlugins.diff:_0-unstable-2026-07-22_=E2=86=92?= =?utf-8?q?_0-unstable-2026-08-18?=
Date: Thu, 20 Aug 2026 20:19:13 +0000
Message-ID: <554809.patch.769c73bcc5b4@nixpkgs.nixlore.dev>
In-Reply-To: <554809@nixpkgs.nixlore.dev>
References: <554809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554809/commits/769c73bcc5b486cd457e33078a6797884e1beb3d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/yazi-rs/plugins/compare/bbac5e75b22a2893ef7cdd2bd6814b15f2abb91e...6af9bf23be808db4a86e89d2fc32d488dcafdd34
---
 pkgs/by-name/ya/yazi/plugins/diff/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/diff/default.nix b/pkgs/by-name/ya/yazi/plugins/diff/default.nix
index a843db3f498b..8a95a1067136 100644
--- a/pkgs/by-name/ya/yazi/plugins/diff/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/diff/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "diff.yazi";
-  version = "0-unstable-2026-07-22";
+  version = "0-unstable-2026-08-18";
 
   src = fetchFromGitHub {
     owner = "yazi-rs";
     repo = "plugins";
-    rev = "bbac5e75b22a2893ef7cdd2bd6814b15f2abb91e";
-    hash = "sha256-lio4pvrqK575q7M+GtRr/5EdA4h2J/7gIvXK8c5rq1U=";
+    rev = "6af9bf23be808db4a86e89d2fc32d488dcafdd34";
+    hash = "sha256-LzIM/X2+/KLo/TO7XhFEBtgkzP7g5O98haOUb1wUCdU=";
   };
 
   meta = {
