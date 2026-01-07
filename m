From: "darkyzhou" <me@zqy.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libopenraw: set meta.platforms to lib.platforms.linux
Date: Wed, 07 Jan 2026 15:41:04 +0000
Message-ID: <477781.patch.87b520e63638@nixpkgs.nixlore.dev>
In-Reply-To: <477781@nixpkgs.nixlore.dev>
References: <477781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477781/commits/87b520e63638440c809994bdc9ab0cc4aa840441
X-GitHub-Login: darkyzhou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libopenraw/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libopenraw/package.nix b/pkgs/by-name/li/libopenraw/package.nix
index f1b3609e79eb..60cf93670cd4 100644
--- a/pkgs/by-name/li/libopenraw/package.nix
+++ b/pkgs/by-name/li/libopenraw/package.nix
@@ -48,10 +48,7 @@ stdenv.mkDerivation rec {
     description = "RAW camerafile decoding library";
     homepage = "https://libopenraw.freedesktop.org";
     license = lib.licenses.lgpl3Plus;
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
+    platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.struan ];
   };
 }
