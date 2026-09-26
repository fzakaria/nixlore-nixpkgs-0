From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] libmng: fix homepage
Date: Sat, 26 Sep 2026 10:26:40 +0000
Message-ID: <567139.patch.28d86030409c@nixpkgs.nixlore.dev>
In-Reply-To: <567139@nixpkgs.nixlore.dev>
References: <567139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567139/commits/28d86030409c30bb6c8abd75708b3b385ab5e593
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmng/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libmng/package.nix b/pkgs/by-name/li/libmng/package.nix
index 13b8b2fc4e9a..3d9d9dee4165 100644
--- a/pkgs/by-name/li/libmng/package.nix
+++ b/pkgs/by-name/li/libmng/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Reference library for reading, displaying, writing and examining Multiple-Image Network Graphics";
-    homepage = "http://www.libmng.com";
+    homepage = "https://sourceforge.net/projects/libmng/";
     license = lib.licenses.zlib;
     maintainers = [ ];
     platforms = lib.platforms.unix ++ lib.platforms.windows;
