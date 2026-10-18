From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samblaster: add riscv64-linux support
Date: Sun, 18 Oct 2026 11:15:30 +0000
Message-ID: <575571.patch.b9c453195cf7@nixpkgs.nixlore.dev>
In-Reply-To: <575571@nixpkgs.nixlore.dev>
References: <575571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575571/commits/b9c453195cf7ce516ec6fd956924705f2a4355b2
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/samblaster/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/samblaster/package.nix b/pkgs/by-name/sa/samblaster/package.nix
index 4032f76d9e5b..0e3c46696b6f 100644
--- a/pkgs/by-name/sa/samblaster/package.nix
+++ b/pkgs/by-name/sa/samblaster/package.nix
@@ -28,6 +28,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ jbedo ];
     license = lib.licenses.mit;
     homepage = "https://github.com/GregoryFaust/samblaster";
-    platforms = lib.platforms.x86_64;
+    platforms = lib.platforms.linux;
   };
 })
