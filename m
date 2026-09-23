From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drumkv1: 1.4.3 -> 1.5.2
Date: Wed, 23 Sep 2026 16:54:15 +0000
Message-ID: <566263.patch.a7aac0585259@nixpkgs.nixlore.dev>
In-Reply-To: <566263@nixpkgs.nixlore.dev>
References: <566263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566263/commits/a7aac05852597a9fb417acd0dc1da26088da810c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drumkv1/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/drumkv1/package.nix b/pkgs/by-name/dr/drumkv1/package.nix
index 6e8e8897a11d..a74f97c9733c 100644
--- a/pkgs/by-name/dr/drumkv1/package.nix
+++ b/pkgs/by-name/dr/drumkv1/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "drumkv1";
-  version = "1.4.3";
+  version = "1.5.2";
 
   src = fetchurl {
     url = "mirror://sourceforge/drumkv1/drumkv1-${finalAttrs.version}.tar.gz";
-    hash = "sha256-tMzNLWclKkYStICOn4ztb2vcYnA2WniSPSjZNk9TmqQ=";
+    hash = "sha256-4rR0JNtQOC5a2ihc/Z0F4+rSEy5aSLNyFu5YzYhF6Og=";
   };
 
   buildInputs = [
