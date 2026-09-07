From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_09/18]_yaziPlugins.mime-ext:_0-unstable-2026-08-07_?= =?utf-8?q?=E2=86=92_0-unstable-2026-09-01?=
Date: Mon, 07 Sep 2026 08:14:26 +0000
Message-ID: <560797.patch.90c2361fe89b@nixpkgs.nixlore.dev>
In-Reply-To: <560797@nixpkgs.nixlore.dev>
References: <560797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560797/commits/90c2361fe89b5f022a04182985b219e29face607
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/yazi-rs/plugins/compare/0be29a913ad61c6d119abfaaf253e96e6af5db67...4dc7f1b6458c2578f4494f10d468c68c1082214f
---
 pkgs/by-name/ya/yazi/plugins/mime-ext/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/mime-ext/default.nix b/pkgs/by-name/ya/yazi/plugins/mime-ext/default.nix
index 8a4076704ef6..311904022383 100644
--- a/pkgs/by-name/ya/yazi/plugins/mime-ext/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/mime-ext/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "mime-ext.yazi";
-  version = "0-unstable-2026-08-07";
+  version = "0-unstable-2026-09-01";
 
   src = fetchFromGitHub {
     owner = "yazi-rs";
     repo = "plugins";
-    rev = "0be29a913ad61c6d119abfaaf253e96e6af5db67";
-    hash = "sha256-IDmmXzQKFx3QZ9u5lMwcTOeWeMPWzIBeKBXkGAgJMaI=";
+    rev = "4dc7f1b6458c2578f4494f10d468c68c1082214f";
+    hash = "sha256-BSAOkL4H4LVMbTRFv4kzGGRpLgtKkfNTEsDH2EQ219Q=";
   };
 
   meta = {
