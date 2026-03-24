From: "Sav Tripodi" <sav@sanico.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] libwebp: add maintainer savtrip
Date: Tue, 24 Mar 2026 11:18:04 +0000
Message-ID: <503005.patch.2482cdcc6b50@nixpkgs.nixlore.dev>
In-Reply-To: <503005@nixpkgs.nixlore.dev>
References: <503005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503005/commits/2482cdcc6b50de9ec3fae9e25c0e48afe331a615
X-GitHub-Login: savtrip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwebp/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libwebp/package.nix b/pkgs/by-name/li/libwebp/package.nix
index ba0c095a593d..a3f4955b96b1 100644
--- a/pkgs/by-name/li/libwebp/package.nix
+++ b/pkgs/by-name/li/libwebp/package.nix
@@ -100,7 +100,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://developers.google.com/speed/webp/";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ ajs124 ];
+    maintainers = with lib.maintainers; [
+      ajs124
+      savtrip
+    ];
     pkgConfigModules = [
       # configure_pkg_config() calls for these are unconditional
       "libwebp"
