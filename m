From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] jade: switch license to x11
Date: Sat, 04 Oct 2025 14:58:06 +0000
Message-ID: <448555.patch.140027f79f0b@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/140027f79f0be45eab1a0d4f72bc7ece8d546ec7
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jade/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ja/jade/package.nix b/pkgs/by-name/ja/jade/package.nix
index 372c559361b2..45d648192f7a 100644
--- a/pkgs/by-name/ja/jade/package.nix
+++ b/pkgs/by-name/ja/jade/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "James Clark's DSSSL Engine";
-    license = "custom";
+    license = lib.licenses.x11;
     homepage = "http://www.jclark.com/jade/";
     platforms = with lib.platforms; linux;
     maintainers = [ ];
