From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] popa3d: add license
Date: Fri, 11 Sep 2026 00:19:48 +0000
Message-ID: <562043.patch.c789472d9edc@nixpkgs.nixlore.dev>
In-Reply-To: <562043@nixpkgs.nixlore.dev>
References: <562043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562043/commits/c789472d9edc3b7bda4227918abdf6d95d7bdaad
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The license describes itself as a heavily cut-down BSD license.
It's even shorter than BSD0, but this is the closest thing we have.
---
 pkgs/by-name/po/popa3d/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/po/popa3d/package.nix b/pkgs/by-name/po/popa3d/package.nix
index 5a2c6b9680c7..f9885809343b 100644
--- a/pkgs/by-name/po/popa3d/package.nix
+++ b/pkgs/by-name/po/popa3d/package.nix
@@ -47,5 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Tiny POP3 daemon with security as the primary goal";
     mainProgram = "popa3d";
     platforms = lib.platforms.linux;
+    license = lib.licenses.free;
   };
 })
