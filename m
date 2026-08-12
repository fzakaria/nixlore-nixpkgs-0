From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] flex_2_5_35: use sri hash
Date: Wed, 12 Aug 2026 18:43:01 +0000
Message-ID: <552007.patch.4232f802825b@nixpkgs.nixlore.dev>
In-Reply-To: <552007@nixpkgs.nixlore.dev>
References: <552007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552007/commits/4232f802825b917ea72ea7ffa17508e713d1dd95
X-GitHub-Login: SFrijters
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
