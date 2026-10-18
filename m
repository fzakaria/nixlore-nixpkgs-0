From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guetzli: add riscv64-linux support
Date: Sun, 18 Oct 2026 13:31:45 +0000
Message-ID: <575606.patch.0c386ae0bf24@nixpkgs.nixlore.dev>
In-Reply-To: <575606@nixpkgs.nixlore.dev>
References: <575606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575606/commits/0c386ae0bf24ac994ee7c75438e20cacdeb3ec00
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guetzli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gu/guetzli/package.nix b/pkgs/by-name/gu/guetzli/package.nix
index 2ecb32068b3e..3666fe24c0b4 100644
--- a/pkgs/by-name/gu/guetzli/package.nix
+++ b/pkgs/by-name/gu/guetzli/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation {
     longDescription = "Guetzli is a JPEG encoder that aims for excellent compression density at high visual quality.";
     homepage = "https://github.com/google/guetzli";
     license = lib.licenses.asl20;
-    platforms = lib.platforms.x86_64;
+    platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.seppeljordan ];
     mainProgram = "guetzli";
   };
