From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xquartz: add booxter as maintainer
Date: Thu, 21 Aug 2025 03:21:26 +0000
Message-ID: <435466.patch.f85fab4bd613@nixpkgs.nixlore.dev>
In-Reply-To: <435466@nixpkgs.nixlore.dev>
References: <435466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435466/commits/f85fab4bd61372224e80fac204f6347a7bd96d16
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xq/xquartz/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index c0932542cd9f..83eb798d786f 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -234,7 +234,7 @@ stdenv.mkDerivation {
 
   meta = {
     platforms = lib.platforms.darwin;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.booxter ];
     license = lib.licenses.mit;
   };
 }
