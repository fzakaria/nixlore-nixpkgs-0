From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_6/7]_yaziPlugins.split-tabs:_0-unstable-2026-05-17_?= =?utf-8?q?=E2=86=92_0-unstable-2026-08-17?=
Date: Mon, 17 Aug 2026 09:56:41 +0000
Message-ID: <553590.patch.91526366b8ef@nixpkgs.nixlore.dev>
In-Reply-To: <553590@nixpkgs.nixlore.dev>
References: <553590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553590/commits/91526366b8eff735383d06d013e30afa919f61e0
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/terrakok/split-tabs.yazi/compare/da25bc0c02f669ef5d939bb03597f4ae557834ec...5adeacdbbbdf0907fdad3ea19adc3f4ece584245
---
 pkgs/by-name/ya/yazi/plugins/split-tabs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/split-tabs/default.nix b/pkgs/by-name/ya/yazi/plugins/split-tabs/default.nix
index 7e51a4963da6..9b7b99d36a6c 100644
--- a/pkgs/by-name/ya/yazi/plugins/split-tabs/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/split-tabs/default.nix
@@ -6,13 +6,13 @@
 
 mkYaziPlugin {
   pname = "split-tabs.yazi";
-  version = "0-unstable-2026-05-17";
+  version = "0-unstable-2026-08-17";
 
   src = fetchFromGitHub {
     owner = "terrakok";
     repo = "split-tabs.yazi";
-    rev = "da25bc0c02f669ef5d939bb03597f4ae557834ec";
-    hash = "sha256-Xb8XKEEZgNL5dZ8EAy9ELDcYGWGq2go+bwdlpydifi8=";
+    rev = "5adeacdbbbdf0907fdad3ea19adc3f4ece584245";
+    hash = "sha256-W+0wyc699FxBkrpvF68VjoFCZT8p70MJBGwYkaNq81U=";
   };
 
   meta = {
