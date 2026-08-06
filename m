From: "nick-linux8" <nick.stationengineer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gavl: change platform to linux only
Date: Thu, 06 Aug 2026 05:10:01 +0000
Message-ID: <549747.patch.da903b7c1123@nixpkgs.nixlore.dev>
In-Reply-To: <549747@nixpkgs.nixlore.dev>
References: <549747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549747/commits/da903b7c11233ac14b4203a98cff6a6b2f4302e5
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gavl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/gavl/package.nix b/pkgs/by-name/ga/gavl/package.nix
index 32a6d6f3237b..06663d21f57d 100644
--- a/pkgs/by-name/ga/gavl/package.nix
+++ b/pkgs/by-name/ga/gavl/package.nix
@@ -51,6 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       nick-linux
     ];
-    platforms = lib.platforms.unix;
+    platforms = lib.platforms.linux;
   };
 })
