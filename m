From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gammu: 1.44.1 -> 1.45.2
Date: Wed, 16 Sep 2026 14:34:58 +0000
Message-ID: <563930.patch.a441ca2cbe1a@nixpkgs.nixlore.dev>
In-Reply-To: <563930@nixpkgs.nixlore.dev>
References: <563930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563930/commits/a441ca2cbe1a436003b844307b2c9a40ba7ee348
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gammu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gammu/package.nix b/pkgs/by-name/ga/gammu/package.nix
index 84c973f422f7..18f1ae13cd9c 100644
--- a/pkgs/by-name/ga/gammu/package.nix
+++ b/pkgs/by-name/ga/gammu/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gammu";
-  version = "1.44.1";
+  version = "1.45.2";
 
   __structuredAttrs = true;
 
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "gammu";
     repo = "gammu";
     rev = finalAttrs.version;
-    sha256 = "sha256-1y49DZMz9avKI2QSuwOLslwrgA76+eaTmpwMLS5O4zk=";
+    sha256 = "sha256-qEv5kiVRZ3pyH+7aVN6DaEsQ9uY0aTD9Wh4onNRUqnQ=";
   };
 
   patches = [
