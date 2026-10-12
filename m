From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vtm: 2026.09.29 -> 2026.10.05
Date: Mon, 12 Oct 2026 09:19:23 +0000
Message-ID: <573124.patch.eb13c960f959@nixpkgs.nixlore.dev>
In-Reply-To: <573124@nixpkgs.nixlore.dev>
References: <573124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573124/commits/eb13c960f95959cb574f9b517f1e7239a9c71f50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vt/vtm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vt/vtm/package.nix b/pkgs/by-name/vt/vtm/package.nix
index 99b2f249a7a7..2ba626a4657e 100644
--- a/pkgs/by-name/vt/vtm/package.nix
+++ b/pkgs/by-name/vt/vtm/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vtm";
-  version = "2026.09.29";
+  version = "2026.10.05";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "directvt";
     repo = "vtm";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-SXVvSnGq9rTCw8SG3jO1f4KAmf5kf5XPxY2fxk0kdlk=";
+    hash = "sha256-SQL3fBA7/PcHFt603y3f/q0wzhD+0VynTouOuNMrCM4=";
   };
 
   nativeBuildInputs = [
