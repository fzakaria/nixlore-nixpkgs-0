From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] digidrie: add riscv64-linux support
Date: Mon, 12 Oct 2026 09:59:49 +0000
Message-ID: <573137.patch.b6478637805f@nixpkgs.nixlore.dev>
In-Reply-To: <573137@nixpkgs.nixlore.dev>
References: <573137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573137/commits/b6478637805fbdf7447b2a6ea1581d38d3df87d2
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/digidrie/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/di/digidrie/package.nix b/pkgs/by-name/di/digidrie/package.nix
index 0fad8cfe3d1e..df10daae7653 100644
--- a/pkgs/by-name/di/digidrie/package.nix
+++ b/pkgs/by-name/di/digidrie/package.nix
@@ -45,10 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/magnetophon/DigiDrie";
     license = lib.licenses.agpl3Only;
     maintainers = [ lib.maintainers.magnetophon ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
+    platforms = lib.platforms.linux;
     mainProgram = "DigiDrie";
   };
 })
