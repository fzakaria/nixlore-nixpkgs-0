From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.tideways: 5.48.0 -> 5.49.0
Date: Fri, 11 Dec 2026 08:37:48 +0000
Message-ID: <600680.patch.9c9364c79092@nixpkgs.nixlore.dev>
In-Reply-To: <600680@nixpkgs.nixlore.dev>
References: <600680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600680/commits/9c9364c7909213782388bb820e74fe380a71c7b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/tideways/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/tideways/default.nix b/pkgs/development/php-packages/tideways/default.nix
index f692a32646fa..b22852c62e80 100644
--- a/pkgs/development/php-packages/tideways/default.nix
+++ b/pkgs/development/php-packages/tideways/default.nix
@@ -26,7 +26,7 @@ in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tideways-php";
   extensionName = "tideways";
-  version = "5.48.0";
+  version = "5.49.0";
 
   src =
     finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system}
@@ -46,15 +46,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     sources = {
       "x86_64-linux" = fetchurl {
         url = "https://s3-eu-west-1.amazonaws.com/tideways/extension/${finalAttrs.version}/tideways-php-${finalAttrs.version}-x86_64.tar.gz";
-        hash = "sha256-95KxLtJmgwxXnARG99PCtpp4gUpd2QxOWmkPDojC1FM=";
+        hash = "sha256-MdMyEjiGDHwwVWf+53AB6BYmu3BC176l1sDPoQMAT3Y=";
       };
       "aarch64-linux" = fetchurl {
         url = "https://s3-eu-west-1.amazonaws.com/tideways/extension/${finalAttrs.version}/tideways-php-${finalAttrs.version}-arm64.tar.gz";
-        hash = "sha256-CEGIDBSNtnqkcPvPzEXT3kqZ+wiJSMWT8JUxXiN15CA=";
+        hash = "sha256-h+2quRMNTHndnU1kFaahcygl8dRDsOv3ms+1akE1df8=";
       };
       "aarch64-darwin" = fetchurl {
         url = "https://s3-eu-west-1.amazonaws.com/tideways/extension/${finalAttrs.version}/tideways-php-${finalAttrs.version}-macos-arm.tar.gz";
-        hash = "sha256-mo7mpEdqKfnrFJP66ADGTceiYLTw7xhk+oVYNzAl4jU=";
+        hash = "sha256-MRhXCr/J0CR1KSVRlQWUh/WG44JBgxr0YbDZPGNbpFo=";
       };
     };
 
