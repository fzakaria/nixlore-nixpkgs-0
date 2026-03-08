From: "Phillip" <psusemiehl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raygui: fix raygui.pc Cflags
Date: Sun, 08 Mar 2026 16:54:36 +0000
Message-ID: <497949.patch.2e659c535908@nixpkgs.nixlore.dev>
In-Reply-To: <497949@nixpkgs.nixlore.dev>
References: <497949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497949/commits/2e659c53590805cad534aac9b3980ea7255cc466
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
