From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minia: add riscv64-linux support
Date: Wed, 21 Oct 2026 15:53:57 +0000
Message-ID: <576898.patch.c5849bfad2d9@nixpkgs.nixlore.dev>
In-Reply-To: <576898@nixpkgs.nixlore.dev>
References: <576898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576898/commits/c5849bfad2d99a4b40780838961d2b47850471d7
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minia/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/minia/package.nix b/pkgs/by-name/mi/minia/package.nix
index 656e289e64e0..f6843e39f6e8 100644
--- a/pkgs/by-name/mi/minia/package.nix
+++ b/pkgs/by-name/mi/minia/package.nix
@@ -46,6 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/GATB/minia";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ jbedo ];
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
   };
 })
