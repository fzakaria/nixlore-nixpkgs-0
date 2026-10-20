From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elastix: add riscv64-linux support
Date: Tue, 20 Oct 2026 14:04:18 +0000
Message-ID: <576419.patch.85061f390578@nixpkgs.nixlore.dev>
In-Reply-To: <576419@nixpkgs.nixlore.dev>
References: <576419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576419/commits/85061f390578d1d618fad62aa32a21f7b666c4ca
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elastix/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/elastix/package.nix b/pkgs/by-name/el/elastix/package.nix
index d78c27b82beb..8d921caa2a22 100644
--- a/pkgs/by-name/el/elastix/package.nix
+++ b/pkgs/by-name/el/elastix/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/SuperElastix/elastix/releases/tag/${finalAttrs.version}";
     maintainers = with lib.maintainers; [ bcdarwin ];
     mainProgram = "elastix";
-    platforms = lib.platforms.x86_64; # libitkpng linker issues with ITK 5.1
+    platforms = lib.platforms.linux; # libitkpng linker issues with ITK 5.1
     license = lib.licenses.asl20;
   };
 })
