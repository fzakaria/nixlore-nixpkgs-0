From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboot: add riscv64-linux support
Date: Mon, 12 Oct 2026 21:40:18 +0000
Message-ID: <573391.patch.55af0b269367@nixpkgs.nixlore.dev>
In-Reply-To: <573391@nixpkgs.nixlore.dev>
References: <573391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573391/commits/55af0b26936731b65604dae7858153b7a9eb6290
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netboot/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/netboot/package.nix b/pkgs/by-name/ne/netboot/package.nix
index a3a61b1ef189..50282491bd35 100644
--- a/pkgs/by-name/ne/netboot/package.nix
+++ b/pkgs/by-name/ne/netboot/package.nix
@@ -40,10 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Mini PXE server";
     homepage = "https://netboot.sourceforge.net";
     maintainers = with lib.maintainers; [ raskin ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
+    platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Only;
   };
 })
