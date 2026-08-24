From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] flex_2_5_35: use sri hash
Date: Mon, 24 Aug 2026 09:35:22 +0000
Message-ID: <556004.patch.ffc47371a47a@nixpkgs.nixlore.dev>
In-Reply-To: <556004@nixpkgs.nixlore.dev>
References: <556004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556004/commits/ffc47371a47ac9f74418941d2beea548db96fd3f
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/flex/2.5.35.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/flex/2.5.35.nix b/pkgs/development/tools/parsing/flex/2.5.35.nix
index 4ee49484f2ab..3ee31be43ccb 100644
--- a/pkgs/development/tools/parsing/flex/2.5.35.nix
+++ b/pkgs/development/tools/parsing/flex/2.5.35.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     url = "https://github.com/westes/flex/archive/flex-${
       lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version
     }.tar.gz";
-    sha256 = "0wh06nix8bd4w1aq4k2fbbkdq5i30a9lxz3xczf3ff28yy0kfwzm";
+    hash = "sha256-9XM3gfdIODfcZ338TpMCIxbc5lpOTIJV4KQt1KM1AHI=";
   };
 
   env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
