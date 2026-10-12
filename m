From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtags: add riscv64-linux support
Date: Mon, 12 Oct 2026 20:29:45 +0000
Message-ID: <573352.patch.cd4c68cdaa03@nixpkgs.nixlore.dev>
In-Reply-To: <573352@nixpkgs.nixlore.dev>
References: <573352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573352/commits/cd4c68cdaa0394e9dbc05cad48cbfd3cbfe64317
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtags/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rt/rtags/package.nix b/pkgs/by-name/rt/rtags/package.nix
index aa37a4b8b709..c1067ff095af 100644
--- a/pkgs/by-name/rt/rtags/package.nix
+++ b/pkgs/by-name/rt/rtags/package.nix
@@ -55,6 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "C/C++ client-server indexer based on clang";
     homepage = "https://github.com/andersbakken/rtags";
     license = lib.licenses.gpl3Plus;
-    platforms = with lib.platforms; x86_64 ++ aarch64;
+    platforms = with lib.platforms; x86_64 ++ aarch64 ++ loongarch64 ++ riscv64;
   };
 })
