From: "Mathew Polzin" <matt.polzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] screen: add mattpolzin to maintainers
Date: Sun, 06 Dec 2026 03:06:17 +0000
Message-ID: <598180.patch.ea162a2d253a@nixpkgs.nixlore.dev>
In-Reply-To: <598180@nixpkgs.nixlore.dev>
References: <598180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598180/commits/ea162a2d253ab5f8c6bbbeca4b000d6879329dd9
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/screen/package.nix b/pkgs/by-name/sc/screen/package.nix
index 4162d533b4d4..490e7c798a5b 100644
--- a/pkgs/by-name/sc/screen/package.nix
+++ b/pkgs/by-name/sc/screen/package.nix
@@ -75,6 +75,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     platforms = lib.platforms.unix;
     mainProgram = "screen";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.mattpolzin ];
   };
 })
