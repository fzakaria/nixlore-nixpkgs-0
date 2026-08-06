From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libmysofa: add hythera as maintainer
Date: Thu, 06 Aug 2026 22:29:37 +0000
Message-ID: <550021.patch.ce255721a24d@nixpkgs.nixlore.dev>
In-Reply-To: <550021@nixpkgs.nixlore.dev>
References: <550021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550021/commits/ce255721a24d18924ab48b3fce395536d02fcc50
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmysofa/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libmysofa/package.nix b/pkgs/by-name/li/libmysofa/package.nix
index 383f4ed4bddc..360cff5d871d 100644
--- a/pkgs/by-name/li/libmysofa/package.nix
+++ b/pkgs/by-name/li/libmysofa/package.nix
@@ -38,6 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/hoene/libmysofa";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ hythera ];
   };
 })
