From: "iridiae" <264424593+iridiae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ftb-app: 1.30.0 -> 1.30.2
Date: Wed, 09 Dec 2026 09:45:55 +0000
Message-ID: <599770.patch.6a414f998d9c@nixpkgs.nixlore.dev>
In-Reply-To: <599770@nixpkgs.nixlore.dev>
References: <599770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599770/commits/6a414f998d9c75bf7f211fd0ed27c2ef2e8501ae
X-GitHub-Login: iridiae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ft/ftb-app/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ft/ftb-app/package.nix b/pkgs/by-name/ft/ftb-app/package.nix
index 487c1f6509e0..3dbd903397c4 100644
--- a/pkgs/by-name/ft/ftb-app/package.nix
+++ b/pkgs/by-name/ft/ftb-app/package.nix
@@ -7,7 +7,7 @@
 }:
 appimageTools.wrapType2 (finalAttrs: {
   pname = "ftb-app";
-  version = "1.30.0";
+  version = "1.30.2";
 
   src =
     let
@@ -15,11 +15,11 @@ appimageTools.wrapType2 (finalAttrs: {
         {
           aarch64-linux = {
             url = "https://piston.feed-the-beast.com/app/ftb-app-linux-${finalAttrs.version}-arm64.AppImage";
-            hash = "sha256-ldH3LhdXwS3vhiUYA/DdO2l7tRpRMs0EC70eeNNHcSc=";
+            hash = "sha256-1Hb2Db57hDdysOFtPfZ0V6HTuIQ6Ozf5IyBfx9/rZd4=";
           };
           x86_64-linux = {
             url = "https://piston.feed-the-beast.com/app/ftb-app-linux-${finalAttrs.version}-x86_64.AppImage";
-            hash = "sha256-NsZXfQj6exU2JWHCT+/NQJ/ivjVrIWVU7lajeS4bDrY=";
+            hash = "sha256-WNNQCslo37hhtuijDTpDm3fiaeIfvrJ9eUUWK11iA3E=";
           };
         }
         .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
