From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] softnet: 0.7.1 -> 0.21.1
Date: Sun, 19 Jul 2026 23:03:33 +0000
Message-ID: <543646.patch.5b08d4431c9d@nixpkgs.nixlore.dev>
In-Reply-To: <543646@nixpkgs.nixlore.dev>
References: <543646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543646/commits/5b08d4431c9d82da36e511a5d70b69bfa4fae05d
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/softnet/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/so/softnet/package.nix b/pkgs/by-name/so/softnet/package.nix
index 11c5395db2a5..afbb3f1258ca 100644
--- a/pkgs/by-name/so/softnet/package.nix
+++ b/pkgs/by-name/so/softnet/package.nix
@@ -5,11 +5,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "softnet";
-  version = "0.7.1";
+  version = "0.21.1";
 
   src = fetchurl {
-    url = "https://github.com/cirruslabs/softnet/releases/download/${finalAttrs.version}/softnet.tar.gz";
-    sha256 = "1g274x524xc85hfzxi3vb4xp720bjgk740bp6hc92d1ikmp0b664";
+    url = "https://github.com/openai/softnet/releases/download/${finalAttrs.version}/softnet.tar.gz";
+    hash = "sha256-vhxz1Hxbn/26Ie++Zbi2QLnUYlCt5YisSVDbziQRq6Y=";
   };
   sourceRoot = ".";
 
@@ -24,8 +24,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Software networking with isolation for Tart";
-    homepage = "https://github.com/cirruslabs/softnet";
-    license = lib.licenses.agpl3Plus;
+    homepage = "https://github.com/openai/softnet";
+    license = lib.licenses.fsl11Asl20;
     maintainers = with lib.maintainers; [ emilytrau ];
     platforms = [ "aarch64-darwin" ];
     # Source build will be possible after darwin SDK 12.0 bump
