From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cutechess: add kangazero as maintainer
Date: Tue, 15 Sep 2026 06:42:55 +0000
Message-ID: <563462.patch.0353b6aa1518@nixpkgs.nixlore.dev>
In-Reply-To: <563462@nixpkgs.nixlore.dev>
References: <563462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563462/commits/0353b6aa15187b67e2877f271242642a3dff3854
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cutechess/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/cutechess/package.nix b/pkgs/by-name/cu/cutechess/package.nix
index 7c2fff8970c8..95b5659cf48e 100644
--- a/pkgs/by-name/cu/cutechess/package.nix
+++ b/pkgs/by-name/cu/cutechess/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://cutechess.com/";
     changelog = "https://github.com/cutechess/cutechess/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kangazero ];
     platforms = with lib.platforms; (linux ++ windows);
     mainProgram = "cutechess";
   };
