From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libvisio2svg: add riscv64-linux support
Date: Thu, 15 Oct 2026 06:08:52 +0000
Message-ID: <574268.patch.f4b2dac0fb6e@nixpkgs.nixlore.dev>
In-Reply-To: <574268@nixpkgs.nixlore.dev>
References: <574268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574268/commits/f4b2dac0fb6e295c8db16846e40d5b185d33abe7
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvisio2svg/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libvisio2svg/package.nix b/pkgs/by-name/li/libvisio2svg/package.nix
index c35d9af0e00e..d7b1dbe147f7 100644
--- a/pkgs/by-name/li/libvisio2svg/package.nix
+++ b/pkgs/by-name/li/libvisio2svg/package.nix
@@ -43,6 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/kakwa/libvisio2svg";
     maintainers = with lib.maintainers; [ erdnaxe ];
     license = lib.licenses.gpl2Only;
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
   };
 })
