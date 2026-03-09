From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] libtirpc: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:51:50 +0000
Message-ID: <498095.patch.f845a9a0778f@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/f845a9a0778f708e41a3b3e006eeebd3c4ee5e52
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtirpc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libtirpc/package.nix b/pkgs/by-name/li/libtirpc/package.nix
index 560039ab7229..1c0abc0f1093 100644
--- a/pkgs/by-name/li/libtirpc/package.nix
+++ b/pkgs/by-name/li/libtirpc/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
       lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version
     };sf=tgz";
     hash = "sha256-VGftEr3xzCp8O3oqCjIZozlq599gxN5IsHBRaG37GP4=";
-    name = "${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    name = "libtirpc-${finalAttrs.version}.tar.gz";
   };
 
   outputs = [
