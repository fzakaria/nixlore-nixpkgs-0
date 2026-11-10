From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apidog: 2.8.52 -> 2.8.56
Date: Tue, 10 Nov 2026 12:55:17 +0000
Message-ID: <586081.patch.7c0b8aba4143@nixpkgs.nixlore.dev>
In-Reply-To: <586081@nixpkgs.nixlore.dev>
References: <586081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586081/commits/7c0b8aba41431ffbbb44c184d6f5a6804eb80d4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apidog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apidog/package.nix b/pkgs/by-name/ap/apidog/package.nix
index 6a4fae65fab6..2d472e5175a8 100644
--- a/pkgs/by-name/ap/apidog/package.nix
+++ b/pkgs/by-name/ap/apidog/package.nix
@@ -7,11 +7,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "apidog";
-  version = "2.8.52";
+  version = "2.8.56";
 
   src = fetchurl {
     url = "https://file-assets.apidog.com/download/${finalAttrs.version}/Apidog-${finalAttrs.version}.AppImage";
-    hash = "sha256-xf+xMayNgJE6ms7/xvTAQj0jZlgPknHvGqNN5DQprsI=";
+    hash = "sha256-4FPl/1HJbEXCXABse3w7Nw+47VMdea+1+3BjMwPLevU=";
   };
 
   extraPkgs = pkgs: [
