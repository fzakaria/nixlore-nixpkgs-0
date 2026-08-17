From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/7]_yaziPlugins.mactag:_0-unstable-2026-07-01_=E2=86=92?= =?utf-8?q?_0-unstable-2026-08-07?=
Date: Mon, 17 Aug 2026 09:56:38 +0000
Message-ID: <553590.patch.77de851c5dbb@nixpkgs.nixlore.dev>
In-Reply-To: <553590@nixpkgs.nixlore.dev>
References: <553590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553590/commits/77de851c5dbb365797e755c107f167dda54dc573
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/yazi-rs/plugins/compare/65559fd3edc33cb0fd24ec92874c763fa5f68e3e...0be29a913ad61c6d119abfaaf253e96e6af5db67
---
 pkgs/by-name/ya/yazi/plugins/mactag/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/mactag/default.nix b/pkgs/by-name/ya/yazi/plugins/mactag/default.nix
index 83c56c8c4fad..bff32ded82ec 100644
--- a/pkgs/by-name/ya/yazi/plugins/mactag/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/mactag/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "mactag.yazi";
-  version = "0-unstable-2026-07-01";
+  version = "0-unstable-2026-08-07";
 
   src = fetchFromGitHub {
     owner = "yazi-rs";
     repo = "plugins";
-    rev = "65559fd3edc33cb0fd24ec92874c763fa5f68e3e";
-    hash = "sha256-SLfwFGOcmlZIUqlSSMk7dEEUZQbKqPMidknS3vtFzPo=";
+    rev = "0be29a913ad61c6d119abfaaf253e96e6af5db67";
+    hash = "sha256-IDmmXzQKFx3QZ9u5lMwcTOeWeMPWzIBeKBXkGAgJMaI=";
   };
 
   meta = {
