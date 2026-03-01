From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] leela-zero: drop maintainer averelld
Date: Sun, 01 Mar 2026 12:43:56 +0000
Message-ID: <495511.patch.f23535f8b929@nixpkgs.nixlore.dev>
In-Reply-To: <495511@nixpkgs.nixlore.dev>
References: <495511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495511/commits/f23535f8b9298ae21de87139572855c6e9a16c2c
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leela-zero/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/leela-zero/package.nix b/pkgs/by-name/le/leela-zero/package.nix
index f55f99ec4b20..e07ae368cd5c 100644
--- a/pkgs/by-name/le/leela-zero/package.nix
+++ b/pkgs/by-name/le/leela-zero/package.nix
@@ -42,9 +42,8 @@ stdenv.mkDerivation {
     description = "Go engine modeled after AlphaGo Zero";
     homepage = "https://github.com/gcp/leela-zero";
     license = lib.licenses.gpl3Plus;
-    maintainers = [
-      lib.maintainers.averelld
-      lib.maintainers.omnipotententity
+    maintainers = with lib.maintainers; [
+      omnipotententity
     ];
     platforms = lib.platforms.linux;
   };
