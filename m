From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_03/13]_yaziPlugins.full-border:_0-unstable-2026-05-13_?= =?utf-8?q?=E2=86=92_0-unstable-2026-08-18?=
Date: Thu, 20 Aug 2026 20:19:14 +0000
Message-ID: <554809.patch.c6f286611b58@nixpkgs.nixlore.dev>
In-Reply-To: <554809@nixpkgs.nixlore.dev>
References: <554809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554809/commits/c6f286611b585f294fd8301cb6c504a92a07aa12
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/yazi-rs/plugins/compare/5d5c4803dd12bab4e4f19d606f8db0c871e6bec5...e1031c618c6b8333df9b50dbfff515c483920d25
---
 pkgs/by-name/ya/yazi/plugins/full-border/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/full-border/default.nix b/pkgs/by-name/ya/yazi/plugins/full-border/default.nix
index 4676bd70ddae..be162e878eb9 100644
--- a/pkgs/by-name/ya/yazi/plugins/full-border/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/full-border/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "full-border.yazi";
-  version = "0-unstable-2026-05-13";
+  version = "0-unstable-2026-08-18";
 
   src = fetchFromGitHub {
     owner = "yazi-rs";
     repo = "plugins";
-    rev = "5d5c4803dd12bab4e4f19d606f8db0c871e6bec5";
-    hash = "sha256-cZlnrlgv8+SFeNgIW69q//i/apcpvAv41q5W8bJwVaI=";
+    rev = "e1031c618c6b8333df9b50dbfff515c483920d25";
+    hash = "sha256-Uk4KhZdQFOwuOsjH7Z81POBfkvgkYoYx2F8HcXe3l7I=";
   };
 
   meta = {
