From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] naev: fix homepage
Date: Fri, 25 Sep 2026 22:34:11 +0000
Message-ID: <566990.patch.f77532ce0ca6@nixpkgs.nixlore.dev>
In-Reply-To: <566990@nixpkgs.nixlore.dev>
References: <566990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566990/commits/f77532ce0ca63513ec9b19d83375b32d89111b06
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/naev/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/naev/package.nix b/pkgs/by-name/na/naev/package.nix
index a988a316c909..efe70d6916ec 100644
--- a/pkgs/by-name/na/naev/package.nix
+++ b/pkgs/by-name/na/naev/package.nix
@@ -123,7 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "2D action/rpg space game";
     mainProgram = "naev";
-    homepage = "http://www.naev.org";
+    homepage = "http://naev.org";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ ralismark ];
     platforms = lib.platforms.linux;
