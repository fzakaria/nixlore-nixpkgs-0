From: "Phillip" <psusemiehl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] raygui: fixed Cflags in raygui.pc generation
Date: Sun, 08 Mar 2026 16:39:41 +0000
Message-ID: <497947.patch.e0d021169112@nixpkgs.nixlore.dev>
In-Reply-To: <497947@nixpkgs.nixlore.dev>
References: <497947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497947/commits/e0d0211691120fc49e65ebb7040e3d36991fb3b8
X-GitHub-Login: backspace-phill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raygui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/raygui/package.nix b/pkgs/by-name/ra/raygui/package.nix
index f008e1659bfb..f2aefbdef6f3 100644
--- a/pkgs/by-name/ra/raygui/package.nix
+++ b/pkgs/by-name/ra/raygui/package.nix
@@ -31,7 +31,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     Description: Simple and easy-to-use immediate-mode gui library
     URL: https://github.com/raysan5/raygui
     Version: ${finalAttrs.version}
-    Cflags: -I"{includedir}"
+    Cflags: -I$out/include
     EOF
 
     runHook postInstall
