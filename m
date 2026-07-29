From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apktool: 3.0.2 -> 3.0.3
Date: Wed, 29 Jul 2026 08:52:30 +0000
Message-ID: <547015.patch.c50c81669222@nixpkgs.nixlore.dev>
In-Reply-To: <547015@nixpkgs.nixlore.dev>
References: <547015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547015/commits/c50c81669222173d15803a6b1af0ffc0ff4433ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apktool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apktool/package.nix b/pkgs/by-name/ap/apktool/package.nix
index a9426671e3b7..c801c6e4d82a 100644
--- a/pkgs/by-name/ap/apktool/package.nix
+++ b/pkgs/by-name/ap/apktool/package.nix
@@ -19,13 +19,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "apktool";
-  version = "3.0.2";
+  version = "3.0.3";
 
   src = fetchurl {
     urls = [
       "https://github.com/iBotPeaches/Apktool/releases/download/v${finalAttrs.version}/apktool_${finalAttrs.version}.jar"
     ];
-    hash = "sha256-7uRmmnBKFOBiNAfmcBsLkYh+YeHkBJy3qCgz4Urotf0=";
+    hash = "sha256-2/kwsHbGub4I1XxEnKzvw73Wtx69WbMGb8Dh9bFPlCM=";
   };
 
   dontUnpack = true;
