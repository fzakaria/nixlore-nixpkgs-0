From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcevcdec: add riscv64-linux support
Date: Mon, 12 Oct 2026 11:06:35 +0000
Message-ID: <573153.patch.2895eff0823e@nixpkgs.nixlore.dev>
In-Reply-To: <573153@nixpkgs.nixlore.dev>
References: <573153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573153/commits/2895eff0823e64786913e955e959403469f5612b
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lc/lcevcdec/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lc/lcevcdec/package.nix b/pkgs/by-name/lc/lcevcdec/package.nix
index f33bb36752e0..167f9fa729b9 100644
--- a/pkgs/by-name/lc/lcevcdec/package.nix
+++ b/pkgs/by-name/lc/lcevcdec/package.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3Clear;
     pkgConfigModules = [ "lcevc_dec" ];
     maintainers = with lib.maintainers; [ jopejoe1 ];
-    # https://github.com/v-novaltd/LCEVCdec/blob/bf7e0d91c969502e90a925942510a1ca8088afec/cmake/modules/VNovaProject.cmake#L29
-    platforms = lib.platforms.aarch ++ lib.platforms.x86;
+    # https://github.com/v-novaltd/LCEVCdec/blob/main/cmake/modules/CMakeProject.cmake#L22
+    platforms = lib.platforms.aarch ++ lib.platforms.x86 ++ lib.platforms.riscv64;
   };
 })
