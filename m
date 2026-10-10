From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] skia: add riscv64 support
Date: Sat, 10 Oct 2026 08:34:03 +0000
Message-ID: <572419.patch.003a36316fcf@nixpkgs.nixlore.dev>
In-Reply-To: <572419@nixpkgs.nixlore.dev>
References: <572419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572419/commits/003a36316fcfc4db562fcce1953b5d7e3411cdee
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skia/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sk/skia/package.nix b/pkgs/by-name/sk/skia/package.nix
index 367314a7e29a..3809a4f00131 100644
--- a/pkgs/by-name/sk/skia/package.nix
+++ b/pkgs/by-name/sk/skia/package.nix
@@ -96,6 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
           "arm" = "arm";
           "aarch64" = "arm64";
           "loongarch64" = "loong64";
+          "riscv64" = "riscv64";
         }
         .${stdenv.hostPlatform.parsed.cpu.name};
     in
@@ -181,7 +182,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://skia.org/";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fgaz ];
-    platforms = with lib.platforms; arm ++ aarch64 ++ x86 ++ x86_64 ++ loongarch64;
+    platforms = with lib.platforms; arm ++ aarch64 ++ x86 ++ x86_64 ++ loongarch64 ++ riscv64;
     pkgConfigModules = [ "skia" ];
   };
 })
