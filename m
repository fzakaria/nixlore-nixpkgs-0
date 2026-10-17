From: "Nader Hajlaoui" <hajlaoui.nader@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] crcpp: add naderhaj to maintainers
Date: Sat, 17 Oct 2026 09:05:24 +0000
Message-ID: <575191.patch.b84f3298bb02@nixpkgs.nixlore.dev>
In-Reply-To: <575191@nixpkgs.nixlore.dev>
References: <575191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575191/commits/b84f3298bb02906d6b57573b6af25150ab0a36da
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crcpp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crcpp/package.nix b/pkgs/by-name/cr/crcpp/package.nix
index 3c7aca994162..69c71d7eee27 100644
--- a/pkgs/by-name/cr/crcpp/package.nix
+++ b/pkgs/by-name/cr/crcpp/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/d-bahr/CRCpp/releases/tag/release-${finalAttrs.version}";
     description = "Easy to use and fast C++ CRC library";
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ naderhaj ];
     license = lib.licenses.bsd3;
   };
 })
