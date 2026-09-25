From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] obex_data_server: remove homepage
Date: Fri, 25 Sep 2026 21:51:11 +0000
Message-ID: <566973.patch.dbe2bc26d8cb@nixpkgs.nixlore.dev>
In-Reply-To: <566973@nixpkgs.nixlore.dev>
References: <566973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566973/commits/dbe2bc26d8cb8821b6ff4fdfb39b6ebc8e7bb630
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obex_data_server/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ob/obex_data_server/package.nix b/pkgs/by-name/ob/obex_data_server/package.nix
index cc02979615cd..606fa67647d2 100644
--- a/pkgs/by-name/ob/obex_data_server/package.nix
+++ b/pkgs/by-name/ob/obex_data_server/package.nix
@@ -42,7 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    homepage = "http://wiki.muiline.com/obex-data-server";
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Plus;
   };
