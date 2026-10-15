From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] methane: add riscv64-linux support
Date: Thu, 15 Oct 2026 05:52:06 +0000
Message-ID: <574262.patch.7f540dacaccb@nixpkgs.nixlore.dev>
In-Reply-To: <574262@nixpkgs.nixlore.dev>
References: <574262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574262/commits/7f540dacaccba0bba776065c524d83469b5c7a98
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/methane/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/methane/package.nix b/pkgs/by-name/me/methane/package.nix
index 810c583f7950..adbf7d1995fa 100644
--- a/pkgs/by-name/me/methane/package.nix
+++ b/pkgs/by-name/me/methane/package.nix
@@ -73,6 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "methane";
     license = lib.licenses.gpl2Only;
     maintainers = [ ];
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
   };
 })
