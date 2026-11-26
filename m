From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libblake3: 1.8.7 -> 1.8.8
Date: Thu, 26 Nov 2026 22:35:09 +0000
Message-ID: <593889.patch.8bfa6b39f875@nixpkgs.nixlore.dev>
In-Reply-To: <593889@nixpkgs.nixlore.dev>
References: <593889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593889/commits/8bfa6b39f875393f00f5df5f2dc77e487cea6e91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libblake3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libblake3/package.nix b/pkgs/by-name/li/libblake3/package.nix
index 3c0550a91723..8f1c05612c23 100644
--- a/pkgs/by-name/li/libblake3/package.nix
+++ b/pkgs/by-name/li/libblake3/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libblake3";
-  version = "1.8.7";
+  version = "1.8.8";
 
   outputs = [
     "out"
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "BLAKE3-team";
     repo = "BLAKE3";
     tag = finalAttrs.version;
-    hash = "sha256-QWNdJh9wSKoc171t+rNei6OF3ANb2K4Oi+3VHEy1BiQ=";
+    hash = "sha256-l8pLuZVy9U9NyiwCpC9W9XS052eHwiHAcozuPjxNKHE=";
   };
 
   sourceRoot = finalAttrs.src.name + "/c";
