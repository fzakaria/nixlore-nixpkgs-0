From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libblake3: 1.8.7 -> 1.8.8
Date: Sat, 28 Nov 2026 04:09:22 +0000
Message-ID: <594447.patch.85c52fbdfb92@nixpkgs.nixlore.dev>
In-Reply-To: <594447@nixpkgs.nixlore.dev>
References: <594447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594447/commits/85c52fbdfb92f2b6650ac576ced0388337411fa4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8bfa6b39f875393f00f5df5f2dc77e487cea6e91)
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
